package explorer

import java.io.*
import java.util.zip.*
import org.json.*

typealias Stores = Map<String,Map<String,*>>

object Restore {
    private val allowed = setOf("explorer.Finish","java.time.Ser","java.time.Instant","[D",
        "java.util.ArrayList","java.util.Arrays\$ArrayList","java.util.Collections\$SingletonList",
        "java.util.Collections\$EmptyList","kotlin.collections.EmptyList","[Ljava.lang.String;","[Ljava.lang.Object;")
    internal fun validate(file:File) {
        val race = object:ObjectInputStream(file.inputStream().buffered()){
            override fun resolveClass(desc:ObjectStreamClass):Class<*> {
                require(desc.name in allowed)
                return super.resolveClass(desc)
            }
            override fun resolveProxyClass(names:Array<String>):Class<*> = throw InvalidClassException("proxy")
        }.use { it.readObject() }
        require(race.javaClass.name=="explorer.Finish")
        fun field(key:String) = race.javaClass.getMethod("get$key").invoke(race)
        require(field("Id")==file.nameWithoutExtension)
        for(key in listOf("Name","Day","Bib")) require(field(key) is String)
        require((field("Details") as List<*>).all { it is String })
        for(item in (field("Photos") as List<*>) + listOfNotNull(field("Bib"))) {
            val name = item as String
            if(name.isNotBlank()) require(File(name).name==name && name!="." && name!=".." && File(file.parentFile,name).isFile)
        }
    }
    private fun prefs(obj:JSONObject,stores:List<String> = Part.PLANS.stores.toList()):Stores {
        require(obj.length()==stores.size)
        return stores.associateWith { store ->
            val entries = obj.getJSONObject(store)
            entries.keys().asSequence().associateWith { key ->
                val entry = entries.getJSONObject(key)
                val v = entry.get("value")
                when(entry.getString("type")) {
                    "string" -> v as String
                    "boolean" -> (v as String).toBooleanStrict()
                    "int" -> (v as String).toInt()
                    "long" -> (v as String).toLong()
                    "float" -> (v as String).toFloat().also { require(it.isFinite()) }
                    "stringSet" -> (v as JSONArray).let { a -> (0 until a.length()).map { a.get(it) as String }.toSet() }
                    else -> throw IOException()
                }
            }
        }
    }
    fun apply(input:InputStream, plans:Boolean, root:File, save:(Stores)->Unit)=
        restore(input,plans,emptySet(),root,save)

    fun full(input:InputStream,selected:Set<Part>,root:File,save:(Stores)->Unit) {
        require(selected.isNotEmpty())
        restore(input,null,selected,root,save)
    }
    @Synchronized private fun restore(input:InputStream, plans:Boolean?,selected:Set<Part>,root:File,save:(Stores)->Unit) {
        val stage = File(root,"import-"+java.util.UUID.randomUUID())
        check(stage.mkdir())
        try {
            val archive = File(stage,"backup.zip")
            val limit = if(plans==true) 16777216L else 2147483648L
            fun copy(src:InputStream,out:OutputStream,max:Long):Long {
                var size=0L
                val crc=CRC32()
                val buf=ByteArray(32768)
                while(true) {
                    val n=src.read(buf)
                    if(n<0) break
                    size+=n
                    require(size<=max)
                    crc.update(buf,0,n)
                    out.write(buf,0,n)
                }
                return crc.value
            }
            archive.outputStream().use { copy(input,it,limit) }
            ZipFile(archive).use { z ->
                val entries=z.entries().asSequence().toList()
                require(entries.size<=10001 && entries.all { it.size in 0..limit } && entries.sumOf { it.size }<=limit)
                require(entries.map { it.name }.distinct().size==entries.size)
                fun extract(name:String,out:OutputStream,max:Long) {
                    val entry=requireNotNull(z.getEntry(name))
                    z.getInputStream(entry).use { require(copy(it,out,max)==entry.crc) }
                }
                fun json(name:String):JSONObject {
                    val bytes=ByteArrayOutputStream()
                    extract(name,bytes,16777216L)
                    return JSONObject(bytes.toString("UTF-8"))
                }
                val m=json("manifest.json")
                val full=plans==null
                require(m.getString("format")=="Runtastic" && m.getInt("schema")==if(full) 2 else 1)
                require(m.getString("category")==if(full) "complete" else if(plans==true) "workout-plans" else "my-races")
                val files=m.getJSONArray("files")
                val next=if(full) {
                    val all=prefs(json("data.json"),Part.values().flatMap { it.stores.toList() })
                    val keys=selected.flatMap { it.stores.toList() }.toSet()
                    all.filterKeys { it in keys }.also { ProgressArchive.validate(it) }
                } else emptyMap()
                if(plans==true) {
                    require(files.length()==0 && entries.size==2)
                    save(prefs(json("workout-plans.json")))
                } else {
                    require(files.length()+(if(full) 2 else 1)==entries.size)
                    if(full && Part.RACES !in selected) {
                        save(next)
                        return
                    }
                    val album=File(stage,"race-album")
                    check(album.mkdir())
                    for(i in 0 until files.length()) {
                        val path=files.getString(i)
                        val file=File(album,File(path).name)
                        require(path=="race-album/"+file.name && !file.exists())
                        require(file.extension.lowercase() in setOf("finish","jpg","jpeg","png","webp"))
                        file.outputStream().use { extract(path,it,if(file.extension=="finish") 16777216L else 67108864L) }
                    }
                    album.listFiles()!!.filter { it.extension=="finish" }.forEach(::validate)
                    val live=File(root,"race-album")
                    val old=File(root,"previous-"+stage.name)
                    if(live.exists()) check(live.renameTo(old))
                    if(!album.renameTo(live)) {
                        if(old.exists()) check(old.renameTo(live))
                        throw IOException()
                    }
                    try {
                        if(next.isNotEmpty()) save(next)
                    } catch(e:Exception) {
                        check(live.renameTo(album))
                        if(old.exists()) check(old.renameTo(live))
                        throw e
                    }
                    old.deleteRecursively()
                }
            }
        } finally { stage.deleteRecursively() }
    }
}
