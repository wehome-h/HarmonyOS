interface IGoodsItem {
  id: number
  name: string
  price: number
  count: number
  img: string
}

@Entry
@ComponentV2
struct Demo30BuilderParam {
  @Local list: IGoodsItem[] = [
    {
      id: 1,
      name: '班俏BANQIAO超火ins潮卫衣女士2020秋季新款韩版宽松慵懒风薄款外套带帽上衣',
      img: '1',
      price: 108,
      count: 1
    },
    {
      id: 2,
      name: '嘉叶希连帽卫衣女春秋薄款2020新款宽松bf韩版字母印花中长款外套ins潮',
      img: '2',
      price: 129,
      count: 1
    },
    {
      id: 3,
      name: '思蜜怡2020休闲运动套装女春秋季新款时尚大码宽松长袖卫衣两件套',
      img: '3',
      price: 198,
      count: 1
    },
    {
      id: 4,
      name: '思蜜怡卫衣女加绒加厚2020秋冬装新款韩版宽松上衣连帽中长款外套',
      img: '4',
      price: 99,
      count: 1
    },
    {
      id: 5,
      name: '幂凝早秋季卫衣女春秋装韩版宽松中长款假两件上衣薄款ins盐系外套潮',
      img: '5',
      price: 156,
      count: 1
    },
    {
      id: 6,
      name: 'ME&CITY女装冬季新款针织抽绳休闲连帽卫衣女',
      img: '6',
      price: 142.8,
      count: 1
    },
    {
      id: 7,
      name: '幂凝假两件女士卫衣秋冬女装2020年新款韩版宽松春秋季薄款ins潮外套',
      img: '7',
      price: 219,
      count: 2
    },
    {
      id: 8,
      name: '依魅人2020休闲运动衣套装女秋季新款秋季韩版宽松卫衣 时尚两件套',
      img: '8',
      price: 178,
      count: 1
    },
    {
      id: 9,
      name: '芷臻(zhizhen)加厚卫衣2020春秋季女长袖韩版宽松短款加绒春秋装连帽开衫外套冬',
      img: '9',
      price: 128,
      count: 1
    },
    {
      id: 10,
      name: 'Semir森马卫衣女冬装2019新款可爱甜美大撞色小清新连帽薄绒女士套头衫',
      img: '10',
      price: 153,
      count: 1
    }
  ]

  @Builder
  builderContent(item: IGoodsItem) {
    Row({ space: 15 }) {
      Image($r('app.media.' + item.img))
        .width(140)
        .height(200)
        .borderRadius(10)
      Column() {
        Text(item.name)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)

        Text('￥' + item.price)
          .width('100%')
          .fontSize(16)
          .fontColor(Color.Red)
          .fontWeight(FontWeight.Bold)
          .textAlign(TextAlign.Start)
      }
      .layoutWeight(1)
      .height(200)
      .justifyContent(FlexAlign.SpaceBetween)
    }
    .width('100%')
  }

  build() {
    Column() {
      ListCom({
        list: this.list,
        listContent: (item: object) => {
          this.builderContent(item as IGoodsItem)
        }
      })
    }
    .height('100%')
    .width('100%')
  }
}

@ComponentV2
struct ListCom {
  @Param list: object[] = []
  @Require @BuilderParam listContent: (item: object) => void

  build() {
    List({ space: 20 }) {
      ForEach(this.list, (item: object) => {
        ListItem() {
          this.listContent(item)
        }
        .width('100%')
      })
    }
    .width('100%')
    .height('100%')
  }
}