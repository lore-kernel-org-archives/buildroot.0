Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5B2606A323
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 12:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dgkGK2WG;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=xes-inc.com header.i=@xes-inc.com header.a=rsa-sha256 header.s=selector1 header.b=JVmBcncp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C0C184097F;
	Wed,  2 Dec 2026 12:16:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wh5uw7bn01Th; Wed,  2 Dec 2026 12:16:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F0B8C40935
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796213809;
	b=qiYLNpPjQuikXRkM7INTXtI+Yuo/GgWWFZ33LfmCvDtB+6TJdoxmp1MoY6dzD7exSG4v
	 9m9Xz5eRBvF9HCWBFx4jp4Ql5gqrxjaHQWXGoGRbYriBV9QlRgIu4xZ4XANoF6jdaKlf4
	 IucW2wbNQl5l+VyPTQQp3GwjeyH7UoS0ahghfdjYMMNdtM7Y9tttR7w0PokU1x+/fWnhg
	 5gIy+CMDrvmMExqzGJE4tuLCfpbQUljLfOQ91wohn9qtgLg19U9TFiiKuTCTqVNx7ukaj
	 Mjxg4rWNFdr5b8rQ3B/iZeM/0ADqXnoMyo0qDlkbb78Mg55iqZ2II63/fG0EBQzR2BQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796213809;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Thread-Topic:Thread-Index:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=oizz7nd4mQQK8TVBr1qTHXH1+kQ96+1SVmsG1NU3+Eg=;
	b=F8rQG3wweOmh2rdJR0qQCsiWLCxuTwIDHOtlOCr8dYORF82vH90Ip/0x88O6MDLliM2y
	 +HHzO1s2EZ/tqzM58R7bF3XuHytCJTt9YFVEGZGEk8Mds0E/TK+HuwvxEf8kkzZu3REBX
	 7ZwPhiTBVIehUGZBTI1/MT9EKntjWoAjsFuO3i/pIR1LaocqHXJtE7/UsopZhf28Mv02e
	 5oOtp0WDnmY3r3LYb225an+nJlngA4U9zTWBPWwDDzc8Ls4m71qauur7ITGbRJQSaWHVz
	 Hs/0zHoZT1yQNSD1zuaF2fJKtOQ4gtuoPcOjQkC8PHtMwvr7DCZBB92V+hHne3nxC9Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=xes-inc.com;
	dkim=pass header.d=xes-inc.com header.i=@xes-inc.com header.a=rsa-sha256 header.s=selector1 header.b=JVmBcncp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796213809;
	bh=oizz7nd4mQQK8TVBr1qTHXH1+kQ96+1SVmsG1NU3+Eg=;
	h=From:To:CC:Date:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dgkGK2WG08gfIq7UFYRkh4Vett7ZxLvULcGGiDNHBTybH6vZJbpC+L7fMv8fiKOGS
	 VWkznT/b3lUZ8IFnJQj2zl7vFyyY3tmLz0Qxq6nqApFojXxtxiJDZLRp/JoVe859mj
	 RMTZycJdg/IP+OSv0hhWsv+NHdWRr2sEcdlOksSeednnYOWdROs3wDz4NmYAHDuluP
	 +mqzj3ao0s2lq2ZEtbMybQoS0h8Bi7M4+v/TIStVO6VTVSA5TG2sKb4LNtXDcbD2db
	 fn1h24qwJ79ljH7o0HNc7rKHE5jWM6kghVLcHTiK3f4Xel+HVXpfDuEWyMK8YThoGj
	 sbJRlAvljmOBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F0B8C40935;
	Wed,  2 Dec 2026 12:16:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2958F158
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 12:16:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1B67240649
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 12:16:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ouGxIdXz7J72 for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 12:16:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C296D40935
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2001:489a:2202:c::62c"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2001:489a:2202:c::62c;
 helo=usg02-bn3-obe.outbound.protection.office365.us;
 envelope-from=vfazio@xes-inc.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=xes-inc.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=xes-inc.com header.i=@xes-inc.com header.a=rsa-sha256
 header.s=selector1 header.b=JVmBcncp
Received: from USG02-BN3-obe.outbound.protection.office365.us
 (mail-bn3usg02on062c.outbound.protection.office365.us
 [IPv6:2001:489a:2202:c::62c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C296D40935
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 12:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xes-inc.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bIWNsAK5LOIhucqGfgly3iOI1ZcL0064iByrKx8Lo4k=;
 b=JVmBcncplChU9kWFCkemTXxLQxzkrrpncN8Dcto6it4b5/VmBXq5mTBWQ7P1nsEZ93R+3y/RA55dG35DOfGsFOEms2XcwaSIUbpy7Nfeay/9h3f2AXyUTrIhVObP8ZWK0esNOCz+jaIlVy+l5KJK0PTO+TOYkWwAdF5Xw7lD4ILcTUR91jfmbZzUVVl5s0ziVQTbZZYunJUlA4h1/D4ZQEqC05+HYC0jnDrAmPIyuq9ElsmL8YgBxq8Zmfz/f6AUUaZ07s4O2hA1D2VVj4e1MDkqDI+/h1kJAKrGqTCkvAEEQBJx7QCaS7RugqOKFbsxetUw9M82DBBx+GdaYzgXyw==
Received: from PH1P110MB1603.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18b::15)
 by SA1P110MB2086.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1ad::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Wed, 2 Dec
 2026 12:16:41 +0000
Received: from PH1P110MB1603.NAMP110.PROD.OUTLOOK.COM
 ([fe80::de5f:f4ab:6e45:cf52]) by PH1P110MB1603.NAMP110.PROD.OUTLOOK.COM
 ([fe80::de5f:f4ab:6e45:cf52%4]) with mapi id 15.21.0639.015; Wed, 2 Dec 2026
 12:16:41 +0000
From: Vincent Fazio <vfazio@xes-inc.com>
To: "buildroot@buildroot.org" <buildroot@buildroot.org>
CC: Bernd Kuhls <bernd@kuhls.net>
Thread-Topic: [Buildroot] [autobuild.buildroot.org] Daily results for
 2026-11-27
Thread-Index: AQHdglb8A2LDgMPZRECGQWkxdKSlGg==
Date: Wed, 2 Dec 2026 12:16:41 +0000
Message-ID: <PH1P110MB1603CF26B80279D49A4C45E09F4CA@PH1P110MB1603.NAMP110.PROD.OUTLOOK.COM>
References: <6b0a5825.d8e4836d.1a537f.251b@mx.google.com>
In-Reply-To: <6b0a5825.d8e4836d.1a537f.251b@mx.google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=xes-inc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1603:EE_|SA1P110MB2086:EE_
x-ms-office365-filtering-correlation-id: ad03a78c-e369-480b-4d0a-08df506e1f4b
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|41320700013|23010399003|55112099003|38070700021|10067099003|56012099006|261009223027099003|261028144727099003|261022105027099003|261026140227099003|18002099003|22082099003;
x-microsoft-antispam-message-info: Xiea78aCS6CkGxJ8cNX9C7FoAA4Miw0Pg2ut6QHcUIHUINEAtDfhj5w7NGonE1RXOeVzXgeH44J2NuyPHqu9oCD/2tv1ftISUfUzmzbB5W9NAa9no/yWTjuyreIfNnxEpBi+QWjGGUJuv6r19dTIgw4V8ZiAuzUUGe+jE1p08vyXPpu0ayBsfkvcTIm/D6ef1X1T28XXXggGUVOa86lyhScuN/Eavh5y+GuwD0Qvqfdx3XBnF1qUhoqsYJqM5XTWomzgcI7thk1LnUoLPEr5EQrFzmr8aLHrEaF7XvHgH63yG42nDv+V+hArhZSfmn20nnJovQyTCV6nMPlq1JyGGz0E/JJu6aRtYepBT6PR+IuXJVU5Val4NYFl+wF2f3i+fI7fsRqbKraA16+U21n1RmJ30/ttmtc9zNbAvYcWIUHAFdA57NS55gP0956Ee6j0U7Ayd7C+H3ldv4AOAdBQINxx5zMQhpUOgVIAhq1Nhbv5og/BpsckQNIfV37975YeFl668UY3mc2BnvNxd3tH28P1NR/Fkx0xzrxqVeUXkeG2u5bfURZrXe+FR8fjZhteIJphQil6fcCd6j5gwbDK05WQbtyakcjMmnImDHweVFbAVGBt0PEGPl0crJQN37z2BeEjQg8ZEQLF+NgJXQSMFLRJn7r5rMXhekscTedjdzo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH1P110MB1603.NAMP110.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(41320700013)(23010399003)(55112099003)(38070700021)(10067099003)(56012099006)(261009223027099003)(261028144727099003)(261022105027099003)(261026140227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?7TO2oxZsuhV9m93xyNC7Ndayblly5HUw3ieer21uarqlnElQCha1DfeFe3X0?=
 =?us-ascii?Q?BVp9J9BinboyxXf4uNRr1Dd76ZXtEazkzfdP0OP/O87/9x+ZJv9KNFUjq49Z?=
 =?us-ascii?Q?zlQliqvFVXLn3XzcWdFDHifUK8uTqHrfTxgpBPHaxm6a2n/7Y961MPTUWaEi?=
 =?us-ascii?Q?pyV4tXwN6mTUHrOgFAf8zWlIwU+h77iCIs6Rc4kFnoaStLobUw4pcUTtoVod?=
 =?us-ascii?Q?NrJ1b7Mik5Fgd3vqH/SjZu8ViVwrR8PRzUDc4uyXrlQmiIws7fjRmGl9HKO4?=
 =?us-ascii?Q?VkYrMuMh7zHyjsCSF8QWXQAwSOJJpNw2GUoEg6AiXPE9fDLeGm5JZajKcuYo?=
 =?us-ascii?Q?EVFujKT7HvFINbKjSBfcJ8931ML+ZjpoxTaTPbajKdKcvAE45pY5PMwYgzNI?=
 =?us-ascii?Q?FXt9dKjLIaXDPriNUgURHgybAtBtJ+jHqauY1EX0U3yikOQWCfk9LjQ/S1qU?=
 =?us-ascii?Q?KTnUg73PmNj786ovxQts9SeGH6Kq2Hq2AcDzwHmEXwGlpFt+IyZABo8oxh/w?=
 =?us-ascii?Q?QV13chbeMvnWyMN43z9DzdGUBH6aJZNWsgXy+dBg2ULeFHESSL9glMA24a1z?=
 =?us-ascii?Q?sh5Ka77cCPR67mE9VZdMgyRGnEqQATqRVQAMIAPoQ6vrHgZBu3D9E1E92Euu?=
 =?us-ascii?Q?H7wcRCGVmv/rffDd1L8XP/4s/y4hOgaW3O5WA4SwI29gI6KBSDwunUvywZS5?=
 =?us-ascii?Q?pDs2KjwYr6xqF9Ur/yrxytlgPEs/XA0291ECdM3D5O12B/1ZgyUraOxaMCUQ?=
 =?us-ascii?Q?SQLXQDHTSZZa1OUmHxAmvrNANDOodkgPt4iXjOOG7t1YmytvgifW5Aee1PvI?=
 =?us-ascii?Q?TZ9UFflvifTieKW2s75JLksyXBkV1V2RdLDwqkXjHovfSF9x2Czf15Ie5Y5g?=
 =?us-ascii?Q?a7z6Tdwt683JU59nH0ad+wXPrl69R1T4iIXzC7P0FAl9vRAahM/3wEyLoLs3?=
 =?us-ascii?Q?3tpbB4aQB4B+NaWZ2k6C/4Gj6YdVS6s0Y93rF6+F/TNHdQ7x0xd6cn60K7+E?=
 =?us-ascii?Q?YWxyQGHgWnIcmuZ57x//GfYDvq4XQ/ryn/X5NnaMJhd6vygbHzrAV7pv2Ul6?=
 =?us-ascii?Q?CItHWEmqQjZb4O3+/h+KiIVM4Jj8H69plhEJBxiBOp65h0qo5VZssV6oqaUp?=
 =?us-ascii?Q?oOKJm8brcig3ouAv2yJTdkHFC1JfPyLNphNqpdEuMSp+qKdusHAutmzLAE1g?=
 =?us-ascii?Q?P+T3CqkUaD3i/ZXBgb0JPxMu+ZhWQNaovLEBEhqSFZw3zDjeBev/c3mv9dSQ?=
 =?us-ascii?Q?qim9V3PtHwqYlB76w04r7+kvxKKdL/x/x6zlcGLFn1KaPTRb61/+0AmDGam0?=
 =?us-ascii?Q?azK9pFXU1LWL4FDEWjYzNye7+PIBQGQdAApNMR1wYFFkOXTdvUfUzKkOQhOp?=
 =?us-ascii?Q?lcPqa3vLlchsB87FzXDnc44jKCp4HdNy3t+E90OKw2e0EFbW8qr7nMvCUeQe?=
 =?us-ascii?Q?EXvTLcEyCCbAdQ4ov2C3imuPEsl+hfBS0mn5tUffnRMkL0ZuMYgXA29CSwft?=
 =?us-ascii?Q?T3uYHEs33c0BsVH8KKuVFutSL9bNEeuHbbTJM1YOEvhXr72BKwIwTGY9bFYK?=
 =?us-ascii?Q?5gmjQ5daQQkfaNhqD9zpqRX07MQlkCfJ6aekOHshp10+8G4SjuaQJsi6HWHs?=
 =?us-ascii?Q?cnneINrnBENyctPpmbqi1Br8AkgBb7Mf5wo1QeFyXHmC?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: xes-inc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1603.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: ad03a78c-e369-480b-4d0a-08df506e1f4b
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 12:16:41.0974 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 2925f1cd-bdc3-4a76-bb38-6159e20a17f1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1P110MB2086
Subject: Re: [Buildroot] [autobuild.buildroot.org] Daily results for
 2026-11-27
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,T_SPF_PERMERROR autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: buildroot <buildroot-bounces@buildroot.org> On Behalf Of Buildroot
> Notifications
> Sent: Friday, November 27, 2026 10:27 PM
> To: buildroot@buildroot.org
> Subject: [External] - [Buildroot] [autobuild.buildroot.org] Daily results for 2026-
> 11-27
> 
> Hello,
> 
> Autobuild statistics for 2026-11-27
> ===================================
> 
>       branch |  OK | NOK | TIM | TOT |
>   2025.02.x  |  4  |  4  |  0  |  8  |
>     master   | 22  | 44  |  1  | 67  |
>      next    |  1  |  3  |  0  |  4  |
> 
> Classification of failures by reason for master
> -----------------------------------------------
>                python3-3.14.10 | 1

This python3 failure

>    x86_64    |        python3-3.14.10         | NOK |
> https://autobuild.buildroot.org/results/97d0d313d99f164e94bf9dfdc4031ba07a2
> 37324 |

Could be fixed [0] but I think there should be additional discussion (see patch).

[0]: https://patchwork.buildroot.org/project/buildroot/patch/20261029173309.1785913-1-bernd@kuhls.net/

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
