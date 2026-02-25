import 'package:flutter/material.dart';

class Anasayfa extends StatefulWidget {
  const Anasayfa({super.key});

  @override
  State<Anasayfa> createState() => _AnasayfaState();
}

class _AnasayfaState extends State<Anasayfa> {
  var tfController = TextEditingController();
  String alinanVeri = "";
  //String resimAdi = "mutlu.png";
  String resimAdi = "baklava.png";
  bool switchKontrol = false;
  bool checkboxKontrol = false;
  int radioDeger = 0;              //birini secmek zorundasin o yuzden value ya farkli degerler verirsin
  bool progressControl = false;    //yuklenme isareti (donen yuvarlak)
  double ilerleme = 50.0;          //istedigin aralikta belirtme
  var tfSaatController = TextEditingController();
  var tfTakvimController = TextEditingController();
  var ulkerlerListesi = <String>[];
  String secilenUlke = "Turkiye";

  @override
  void initState() {      //veri listesinden veri okuma islemleri initState ile olur
    ulkerlerListesi.add("Turkiye");
    ulkerlerListesi.add("Italya");
    ulkerlerListesi.add("Japonya");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text("WIDGETS"),
      ),
      body: SingleChildScrollView(            //center a alt+enter yapip scroll ozelligini verdik.
        child: Center(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(alinanVeri,style: TextStyle(fontSize: 14),),
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: TextField(
                  controller: tfController,decoration:const InputDecoration(hintText: "Veri"),
                  keyboardType: TextInputType.number,
                  obscureText: true,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: ElevatedButton(
                    onPressed: (){
                      setState(() {
                        alinanVeri = tfController.text;
                      });
                    },
                    child: const Text("Veriyi Al"),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: (){
                      setState(() {
                        //resimAdi = "mutlu.png";
                        resimAdi = "kofte.png";
                      });
                    },
                    child: const Text("1.resim"),
                  ),
        
                  //Image.asset("resimler/$resimAdi"), // ya indirip boyle yapicaksin
                  SizedBox(
                    width: 48,height: 48,
                    child: Image.network("http://kasimadalan.pe.hu/yemekler/resimler/$resimAdi"), // ya da internet sitesinden boyle alacaksin.
                  ),
        
                  ElevatedButton(
                    onPressed: (){
                      setState(() {
                        //resimAdi = "uzgun.png";
                        resimAdi ="ayran.png";
                      });
                    },
                    child: const Text("2.resim"),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(
                      width: 200,
                      child: SwitchListTile(
                          title: const Text("dart"),
                          controlAffinity: ListTileControlAffinity.leading,   //solda durmasini saglayacak.
                          value: switchKontrol,
                          onChanged: (veri){
                            setState(() {
                              switchKontrol = veri;
                            });
                          },
                      ),
                    ),
                    SizedBox(
                      width: 200,
                      child: CheckboxListTile(
                        title: const Text("flutter"),
                        controlAffinity: ListTileControlAffinity.trailing,   //sagda durmasini saglayacak.
                        value: checkboxKontrol,
                        onChanged: (veri){
                          setState(() {
                            checkboxKontrol = veri!; //nullable olabilir diye
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(
                      width: 200,
                      child: RadioListTile(
                        title: const Text("Barcelona"),
                        value: 1,
                        groupValue: radioDeger,
                        onChanged: (veri){
                          setState(() {
                            radioDeger = veri!;
                          });
                        },
                      ),
                    ),
                    SizedBox(
                      width: 200,
                      child: RadioListTile(
                        title: const Text("Real Madrid"),
                        value: 2,
                        groupValue: radioDeger,
                        onChanged: (veri){
                          setState(() {
                            radioDeger = veri!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Padding(                                       //switch ve checkbox in kontrolu icin
                padding: const EdgeInsets.all(5.0),
                child: ElevatedButton(
                  onPressed: (){
                    print("Switch Durum : $switchKontrol");
                    print("CheckBox Durum : $checkboxKontrol");
                    print("Radio Durum : $radioDeger");
                    print("Slider Durum : $ilerleme");
                    print("Ulke Durum : $secilenUlke");
                  },
                  child: const Text("Goster"),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: (){
                      setState(() {
                        progressControl = true;
                      });
                    },
                    child: const Text("Basla"),
                  ),
                  Visibility(visible: progressControl, child: const CircularProgressIndicator()),
                  ElevatedButton(
                    onPressed: (){
                      setState(() {
                        progressControl = false;
                      });
                    },
                    child: const Text("Dur"),
                  ),
                ],
              ),
              Text(ilerleme.toInt().toString()),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Slider(
                  max: 100.0, min: 0.0,
                  value: ilerleme,
                  onChanged: (veri){
                    setState(() {
                      ilerleme = veri;
                    });
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    width: 100,
                    child: TextField(
                      controller: tfSaatController,
                      decoration: InputDecoration(hintText: "Saat"),
                    ),
                  ),
                  IconButton(
                      onPressed: (){
                        showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(DateTime.now())) //sistemin o anki saati
                        .then((value){
                          tfSaatController.text = "${value!.hour} : ${value!.minute}";
                        });
                      },
                      icon: Icon(Icons.access_time),
                  ),
                  SizedBox(
                    width: 100,
                    child: TextField(
                      controller: tfTakvimController,
                      decoration: InputDecoration(hintText: "Takvim"),
                    ),
                  ),
                  IconButton(
                      onPressed: (){
                        showDatePicker(context: context,initialDate: DateTime.now(), firstDate: DateTime(2000), lastDate: DateTime(2030))
                        .then((value){
                          tfTakvimController.text = "${value!.day} / ${value!.month} / ${value!.year}";
                        });
                      },
                      icon: Icon(Icons.date_range),
                  ),
                ],
              ),
              DropdownButton(
                value: secilenUlke,
                items: ulkerlerListesi.map((ulke) {           //olusturdugumuz liste => map=> toList
                  return DropdownMenuItem(value:ulke ,child: Text(ulke),);   //dropdownmenuitem bir liste istiyordu onu olusturduk ve items a aktardik
                }).toList(),
                icon: Icon(Icons.arrow_drop_down),
                onChanged: (veri){
                  setState(() {
                    secilenUlke = veri!;
                  });
                },
              ),
              GestureDetector(            //buton olmayan bir gorsele,containera tiklama ozelligi kazandirir.
                  onTap: (){
                    print("Container tek tiklandi");
                  },
                  onDoubleTap: (){
                  print("Container cift tiklandi");
                  },
                  onLongPress: (){
                    print("Containera uzun tiklandi");
                  },
                child: Container(width: 300,height: 250,color: Colors.red)),
            ],
          ),
        ),
      ),
    );
  }
}
