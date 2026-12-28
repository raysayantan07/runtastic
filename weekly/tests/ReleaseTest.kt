package explorer
import org.json.*
fun main(){
    fun entry(n:Int)=JSONObject().put("tag_name","v0.$n").put("published_at","2026-01-01T00:00:00Z")
        .put("assets",JSONArray().put(JSONObject().put("name","Runtastic-v0.$n.apk")
            .put("browser_download_url","https://github.com/raysayantan07/runtastic/releases/download/v0.$n/Runtastic-v0.$n.apk")
            .put("size",12345).put("digest","sha256:"+"a".repeat(64))))
    val bad=entry(500)
    bad.getJSONArray("assets").getJSONObject(0).put("browser_download_url","https://invalid.example/app.apk")
    val data=JSONArray().put(entry(999)).put(entry(1000).put("prerelease",true))
        .put(entry(2000).put("draft",true)).put(entry(3000).put("assets",JSONArray()))
    check(ReleaseInfo.latest(data.toString())!!.code==1000)
    check(ReleaseInfo.latest(JSONArray().put(bad).toString())==null)
    check(ReleaseInfo.code("v0.142-beta")==null)
    val noHash=entry(144)
    noHash.getJSONArray("assets").getJSONObject(0).remove("digest")
    check(ReleaseInfo.latest(JSONArray().put(noHash).toString())==null)
    check(ReleaseInfo.latest("[]")==null)
    val r=ReleaseInfo.latest(JSONArray().put(entry(143)).toString())!!
    fun accepts(id:String=ReleaseInfo.ID,old:Long=142,new:Long=143,name:String="0.143",
                cert:String=ReleaseInfo.CERT,min:Int=29)=r.compatible(id,old,new,name,cert,35,min)
    check(accepts() && !accepts(old=143) && !accepts(new=144) && !accepts(name="0.144"))
    check(!accepts(id="other") && !accepts(cert="other") && !accepts(min=36))
    println("Release selection and rejection checks passed")
}
