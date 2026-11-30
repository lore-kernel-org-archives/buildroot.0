Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F12606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 14:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PyJJu80H;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=smartandconnective.com header.i=@smartandconnective.com header.a=rsa-sha256 header.s=selector1 header.b=Cve6OEPf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA57D809EE;
	Mon, 30 Nov 2026 14:22:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cGlgQKXl_uLF; Mon, 30 Nov 2026 14:22:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BBCC380D01
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796048575;
	b=lhvV28WIU6d4Hs5/9hvj1gMu7ddf43CBSLd6mB+Txu8/eKFZrkkSDw1C4IKmeYLWqKRg
	 Uf132EDHuybd9FAQjyPiTSJpEjVT3j9AcMZQEmbtpcHg20a9ZsWqMFNkkl0zB+VlKG98C
	 Ai/4ulT4WafC+peu9ckh0MH5JI4fNjMwipBCmrBob5TuwbyJGFbPxO3QIf6j4IaCdapRC
	 AVNbXSX/EqiYW7v9wXhdb+IY0iYnDOT/n1Yca7HLtUd+W/9c9AUjpMhbZRXSFYQ5pm/SZ
	 BWzWZ0Ttwvr32jR8tvMgTJ/XGbvutw/Zv0bOQx663//P6xuUCaxvPg3mSz9puiIZZLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796048575;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Thread-Topic:Thread-Index:
	 Date:Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=90GxLOWs/vbjKd/GnpQWT1OR+9iVPvYUfVusNTkySVw=;
	b=agqCspiT48UkiWw018HW3f8OxV6CfCQeYem3NAIlZwLcPGTcyCn6GGp3zn1pWpaatst3
	 M1FkOuem60gO8Y64+oDfrsRGuL1G1fjY/OfymQMYwe7bIzKPnbYPjaMfkBev1svKYTKL1
	 mrHeTjBK9IBFKvG1mgb9TNy7Ffduvcm4IDmP2ThGGM8bv6N4MJrp7/LarfEaNLa051yYK
	 IQpiVKfMKRAHgLHAzLi0l8bRLmaOjpuxSxKFonkDG0Bbtp8trRJRMftCE2ATsXs605ssL
	 E6U6J7VXUsUPk2ZwJjBYvbCQmb5HCDXC5gHvK4x16VcYaijC33PwAttZzfXF6d4l6UQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=smartandconnective.com;
	dkim=pass header.d=smartandconnective.com header.i=@smartandconnective.com header.a=rsa-sha256 header.s=selector1 header.b=Cve6OEPf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796048575;
	bh=90GxLOWs/vbjKd/GnpQWT1OR+9iVPvYUfVusNTkySVw=;
	h=From:To:CC:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PyJJu80H8XAKCb2xnU1VVpnvHf0HvCnRIsyylCFNLV4HUlSlaRn6sn5WG9wcjTslD
	 tWkLyxhH3YfOKYEQA/jaqLdNtt1SEmYqJnsla2rkfHKo8ykUfzFSNWRM7+1QXih+oU
	 NUVXECLncBQ5b7AcVZiCf+s3XjIS1AnTXpHJI7boRBuOkGs9mnYCuflTLYUvz41wtM
	 XRaRVB92OIxsLDLdqvwiz55bXUYZ9cONM3k1KoauYlvfY6z+il2E7jGJJ6pkLh+yvW
	 VAqXp623KdI98QA+J84biN9UXVqBJ+q/nQokOXB/oGNrqErd5K+mF1pGArljVGktfd
	 oiuUrpxWvaJUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BBCC380D01;
	Mon, 30 Nov 2026 14:22:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E20F49D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 14:22:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 55AD980D01
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 14:22:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id en11uMk1hdEh for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 14:22:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 36617809EE
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::2"
Received-SPF: Pass (sender SPF authorized) identity=helo;
 client-ip=2a01:111:f403:c20a::2;
 helo=paup264cu001.outbound.protection.outlook.com;
 envelope-from=slaveze@smartandconnective.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=smartandconnective.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=smartandconnective.com header.i=@smartandconnective.com
 header.a=rsa-sha256 header.s=selector1 header.b=Cve6OEPf
Received: from PAUP264CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170110002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 36617809EE
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 14:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=smartandconnective.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p6MrMjFxnsr60JPxk7pdc6+UB36SMl8ycOs+G1V3C24=;
 b=Cve6OEPfmYudqAqDtzqZOEkvVBXrDxvW4gOpffi6NnuFCF53F4BFA2ERwdtdE1ZGq6SafBUy5Gw9WBgilC5JMoxpNa8UT3bh/Ij8IPaWFoj4okm+T4ApquRXkJrbI0aVlWPmWQY/lLMaH/evgMZAyHbRhDB77BK+McbK/8LYkkddxfr5eVyRc1ZBnQxxLgI7X58SoaXlI6Tk3AijdZIBJc8ZsusbP3ONdR/iauo/0F+IZEdQfSwnGqnnpitdxl5M1Lp6Rzqc3+4hQP1v/Kwg+GKCBSXTTr0QObuUR9F2s/AIYBwW8/U3JMmkdK2viwrHZOIZWulCRQY3oAKkPNw2QQ==
Received: from MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:23::6) by
 PARP264MB5661.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:4bc::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Mon, 30 Nov 2026 14:22:44 +0000
Received: from MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM
 ([fe80::8b80:947d:34dd:b1d1]) by MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM
 ([fe80::8b80:947d:34dd:b1d1%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 14:22:44 +0000
From: Sebastien LAVEZE <slaveze@smartandconnective.com>
To: "buildroot@buildroot.org" <buildroot@buildroot.org>
CC: Sebastien LAVEZE <slaveze@smartandconnective.com>, Eric Le Bihan
 <eric.le.bihan.dev@free.fr>
Thread-Topic: [PATCH v2] package/{rust, rust-bin}: bump version to 1.100.1
Thread-Index: AQHdgNZDlGwULYgkLUyxnTzRjKpjfg==
Date: Mon, 30 Nov 2026 14:22:43 +0000
Message-ID: <20261130142240.3859025-1-slaveze@smartandconnective.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=smartandconnective.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MR1P264MB3425:EE_|PARP264MB5661:EE_
x-ms-office365-filtering-correlation-id: fb1eb896-eb01-448a-2465-08df4eed664a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|6133799003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|18002099003|9063799003|13003099007|260925022911599003|260925021311599003|260925021911599003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003|261021135927099003|261021123027099003|261021121427099003|38070700021|41080700001;
x-microsoft-antispam-message-info: 9DBmF6k4/bnecT7+Vc1l8ZAObS+bi6Jo8kSbbwsNuXvabBEfMbT0sj/ODLFDiYsgIFIituwaXe60xidCa6KHAiY1mTUs6vz7+pmUODSukbDLKl5QmjWxWpqxvdcETUhMIBLJaY4fuibPZeh2xHYDyps79Jl3KXGAGr5Rj9L7ksyzvy0QBzFGz9CCTUfrzMrgEysrkTNa1e7MRHQeah0NF2Ov+yeTocFAd1YhtX96qJ93xm8ltvWBFQ56UdOs+MPG3iuqJiOATfCKeQew45C30XNqwjbZjkrw9Sg1PEq6A+eKaFSPiqxo7cv93k07XYHV4n+4bL4pGUgrKBBBaRAV3SG4prgrMUOUSTJQrVXoXhX1pLJC2yMBCjubFXaulY5BCQTdTxFutU7goXcFaUbWt+BQwIxJ7qyPwPTiqD2ZBc5Cf8HeB6qS+tPiS/TYK++QG0hQBwDvvMRRpTRuzXmiH92Du24jz1eaFvPOpEivp2v+y7x1Fh8ws8Ew8krV9R+TOa3Q6rsRUm4DqFDd+moezOlgso0HVTDy0/xzoN1MXjhUaiisAdo6Ngu2iQnUtNUVEQV1on15yXHacEOwz0IT1v6T72FnwppODcwBuJbFbseBUufQQiW2K5bMx6mzPOYA0iXo3tDR/FJVeH46oXbFWO78Hy6y95RCP4iin+Gg2vsCjNed5WqDdz9fn/tOEfi5QpE2L81TABj9bBcrRqQEdg==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(6133799003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(18002099003)(9063799003)(13003099007)(260925022911599003)(260925021311599003)(260925021911599003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021135927099003)(261021123027099003)(261021121427099003)(38070700021)(41080700001);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ajVXcUd4aVB4bCt1MU5CMWlCTlVJQ1VHNVNvdE91SGZNQnNEc1kwQ2hQcmZY?=
 =?utf-8?B?d050U3dCdjJqL0gyMkx5UzNJRzZacGplYU15NTZtM0kvNjA1N0R2Z3YxNWpV?=
 =?utf-8?B?V1VNUHFpVXhTd3lJcHErb2VsUlpad053aFp0UnhCbTB4T0QrQThLbnZzKzdv?=
 =?utf-8?B?cngzeFE4N1NwQXl1TXdSbjc1V3p4WmVQbWVBZHF2R1YrcHBvdGhPVFpBMHRk?=
 =?utf-8?B?ZTBVT2VrRk12ZmRSQW5LbEJHbWNMblU3OGFXYms2QTMrSU5ZR1diQktGNWI2?=
 =?utf-8?B?bnFlUHRMT1JDU21TWUhtNGVoSHplNVdVaFZ1b0lTeWgzb1ZhUERCYUdkWXQz?=
 =?utf-8?B?VHVsT2F1aFczeDNmVGJZSlM1QXBIM1NqaGRzdEpUWHo3SktCRjRIV0ZrT0J0?=
 =?utf-8?B?cCtHV2lUVmQ1RVBxaXYwYmlmZFkyVWJtckZ1V3hpUWFsV3F2WWtCeVJEV21l?=
 =?utf-8?B?MzBoN3ZRRk9NKy9XZWlJWkVFME54NmNPVGRPd3hPK3NmY21RbWFqeHFXUFBN?=
 =?utf-8?B?SXExR1FiYUhtZU0wZ0RSNzNYOGRwaTJHVVprVzFRQ1I5UXloeDNsQ0hNRHl0?=
 =?utf-8?B?ZDVRYUxKSGdtSnVmeDVYWEFtbzVGWVBSWW50VjBzM3gzUEkza1lheXFQYTIx?=
 =?utf-8?B?Vy8vM3VmcVhVdGk4aVRHNlkzWFZrUUttOWdSN29JZ1YwZm04Q1N4SXQ2dXBU?=
 =?utf-8?B?YkFMcVROSEQ3ZzByQmQzUkVxQXRwOW1FL214My80eUlkZWFaZnFMSmcwVzln?=
 =?utf-8?B?M1p0TjV3QkQxd05QeFhyK3FnMjY5RzFsMUxqY2tZdm00L2RVUUZqclF3aXJ3?=
 =?utf-8?B?UVUvMlRtYmlPY2Rqb25rOW5iNnNUWTlJSFdTN2tBL0FKdkhqbnVmaWxnNWVh?=
 =?utf-8?B?Y2g0eGgzanNNWEdVMU5mR09NdDBXcVlIMG9CdUptTVROTUg5TU9YSWJaQjFK?=
 =?utf-8?B?L3c1T2NmTVhsRklmTE5wU0k0QnppZVFweG1qNDgwZ3dBQVlZTi95RDJZUkxI?=
 =?utf-8?B?ekh6QkNTamNaNmJoMnNJVW9VbklMVS9QakhzRFFWUldNa3cyeStyTXRXMWZF?=
 =?utf-8?B?UVprVUl1R0tzUkorTnBCT0psOHBlWDlPYVFaS3RvVEJ4WXNJTmpIZ2NoYXpp?=
 =?utf-8?B?Z1VQNW1GNGFyZmRjc3o2Wm04VUxZOENwOTNyWVBzN3Nad3pPbTVwVFNBL3J2?=
 =?utf-8?B?aUR5OFJWdjcycE5nVS9kTERZYU1hSE51bGtGVWtEY2cvTzU3K08vU0FaMEF5?=
 =?utf-8?B?QmhidHRZZ1Btd3VsVEsvM2dwd1prWGowK2JaRTFXREc3MFRDSGtjWVhndkhX?=
 =?utf-8?B?dUh3SmdSb3AvL1pBSnlJSDFjZ29WZStJOEMxUEpydmpZU0RJS2Mvb05hN05p?=
 =?utf-8?B?b1k3QnI2czMxMHZISlFSOWgrVmpwakpPMnJCS2JCLytTNWtLSi9abUtGZXQr?=
 =?utf-8?B?Z01kY3FiZHB6dFd0by9IOG5LTm43UUhkUW4rNVp5cFFrRzJBRGJlUnhGTXNB?=
 =?utf-8?B?UzYzUWZWdEZxS0VjYWptdHlHdGk5VnNxSWFSMVVQYWhKdnV5UVFLdGtZRkZD?=
 =?utf-8?B?QlNDMkJ5UGVIaG1uZzJwbkUzWVFSSVpJRnA5ZC9pTUpqNDdtS3BCK0ozTUc5?=
 =?utf-8?B?ODM4NEEvS3JPeWtBcU9VcGx2YUo5U2xyc2JHbDNZZk5jb0pUTnFBNkNNUjNB?=
 =?utf-8?B?dWRIY1dSemh4NmF2QTd3Qnc3L3NzQXFteUI5YnAveGZYd0V3dFRjSHplMnFX?=
 =?utf-8?B?dWh1U1dKSXpwYzVKdkVLZlNrYU94NEJwUDhXR3JhWWlsSmhHOUovSzVmVlpt?=
 =?utf-8?B?d2l1SVZQSVRIUmVLMkR3OGxtRlBBWkx2eEdLdmN6bTlvM3RlM0lkVnVSdmhK?=
 =?utf-8?B?WUY2d1hOb2F2dGx0eWFiN3R4S29jSHVoeCtUTjNaZEtKTmZHWU5DbGc0NDVY?=
 =?utf-8?B?Yzl3OUpuejI2dU5PcDdhTmpkMHg5bFAzbkFMMzUvQmlXOGhqZE8yd1JhbzVD?=
 =?utf-8?B?dU8vSktHeFBuNUd5VFRGN2VZTWYxenVucHRscFpOMDJ1RkhEZzZvcFBvZ20y?=
 =?utf-8?B?Mk1hK2NCOXAyKzJCcHh5dHUxOUVzSDY5YXhXakxteDBlMDhlVDA2OTVlOGl3?=
 =?utf-8?B?aWYvM0Z0UVYrTmEwMjRRdlV6R3orVTFDTVllQituQVdpV1Nkb2tZWlFGQWlt?=
 =?utf-8?B?STlCZXdPMHVTQnFPRm5TRzZRTzlzVHl0UnV6ZFpGNWcyS1FFYWw4bXVTZWZw?=
 =?utf-8?B?VHJxU2RYQmhXQTdWZThoY0UzSlBRRlVYZXk0NzNaM21SZDZ3dkZHbGgwNXh2?=
 =?utf-8?B?Y1RGalNVMWhsTWhHa21iM3ExVkg0cHk0alhNYWY1Y3J0V0pxZncyMncwWnBk?=
 =?utf-8?Q?RBQj955FYgbrIM8s=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: smartandconnective.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: fb1eb896-eb01-448a-2465-08df4eed664a
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 14:22:43.9045 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7f3dead9-eeef-44dc-ad5d-e14fabd26082
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: w5xi/IlebcTqSa55Jn5U+ya49OXBsroxJX9Kob9EdStf4+xG9EEyxsVPDn755VZyeDcrph9PqcjRMmDgH6/4UrHU9Xda96flwOkFhsteIkQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PARP264MB5661
Subject: [Buildroot] [PATCH v2] package/{rust,
 rust-bin}: bump version to 1.100.1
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sebastien Laveze <slaveze@smartandconnective.com>

Upstream uses stage0 Cargo 1.99.0 [1] even when stage1 rustc builds
stage2 [2]. With that Cargo, rustc detects unused crates itself and
fulfills rustc-main's #[expect(unused_crate_dependencies)].

Buildroot uses Cargo 1.100.1 from host-rust-bin. It requests
unused-externs-silent, so rustc skips the expected lint. Cargo also
flags proc_macro and test in the intentionally empty sysroot crate.
Bootstrap sets build.warnings to "deny" [3], so backport the upstream
fixes for rustc-main and sysroot [4].

https://blog.rust-lang.org/2026/11/27/Rust-1.100.1/

[1] https://github.com/rust-lang/rust/blob/1.100.1/src/stage0#L387-L388
[2] https://github.com/rust-lang/rust/blob/1.100.1/src/bootstrap/src/core/builder/cargo.rs#L624-L628
[3] https://github.com/rust-lang/rust/blob/1.100.1/src/bootstrap/src/core/builder/cargo.rs#L1326-L1331
[4] https://github.com/rust-lang/rust/commit/daa24324904fa6aa460a22de733068c8dcb0323d

Signed-off-by: Sebastien Laveze <slaveze@smartandconnective.com>

---
Changes v1 -> v2:
  - Update to 1.100.1.
  - Backport the rustc-main fix for the source build failure reported
    by Bernd Kuhls.
  - Backport the sysroot manifest change for proc_macro and test.
---
 package/rust-bin/rust-bin.hash                | 132 +++++++++---------
 package/rust-bin/rust-bin.mk                  |   2 +-
 ...p-unused-dependency-lint-expectation.patch |  50 +++++++
 package/rust/rust.hash                        |   4 +-
 package/rust/rust.mk                          |   2 +-
 5 files changed, 120 insertions(+), 70 deletions(-)
 create mode 100644 package/rust/0001-rustc-main-drop-unused-dependency-lint-expectation.patch

diff --git a/package/rust-bin/rust-bin.hash b/package/rust-bin/rust-bin.hash
index 9eaef55cee..d6ce8961f7 100644
--- a/package/rust-bin/rust-bin.hash
+++ b/package/rust-bin/rust-bin.hash
@@ -1,72 +1,72 @@
 # Generated with utils/update-rust
 # Do not edit manually
 
-# From https://static.rust-lang.org/dist/rust-1.99.1-aarch64-unknown-linux-gnu.tar.xz.sha256
-sha256  a48fb1e853be56ce9b8e2751f5464dbd5e16440cd81e237920f3a5e7e806333e  rust-1.99.1-aarch64-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-1.99.1-i686-unknown-linux-gnu.tar.xz.sha256
-sha256  f5fae4c94233314fef8cc186e0bb8b7cd4165ee39268fcdb5d1fcd69afd7d7ae  rust-1.99.1-i686-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-1.99.1-powerpc-unknown-linux-gnu.tar.xz.sha256
-sha256  c4266fb77a8991036df4104f2aa0c644a9f1758534592193c977d2d40b5bbcf6  rust-1.99.1-powerpc-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-1.99.1-powerpc64-unknown-linux-gnu.tar.xz.sha256
-sha256  cf1e4959d25c526cd368e43020cdf4c87b7c7c4b7ef113d9b4447c503bdb5763  rust-1.99.1-powerpc64-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-1.99.1-powerpc64le-unknown-linux-gnu.tar.xz.sha256
-sha256  6791ac9124ac16d883f9f78e39e29a6a34230ab0bddade975ee9aae53a2933b8  rust-1.99.1-powerpc64le-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-1.99.1-riscv64gc-unknown-linux-gnu.tar.xz.sha256
-sha256  88294018ee59ca9528cd273fe5d8148b8d3b04ad08f02adcd000983aa9773820  rust-1.99.1-riscv64gc-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-1.99.1-s390x-unknown-linux-gnu.tar.xz.sha256
-sha256  4ad1eee9e91f8f21be99cf2aedae2543addc54e0747e2588d87b9e8516b974e3  rust-1.99.1-s390x-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-1.99.1-x86_64-unknown-linux-gnu.tar.xz.sha256
-sha256  231fcae47ee950621374725b5fc3b5441d2fbda2955ac45dd7dc816d8876cfe7  rust-1.99.1-x86_64-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-aarch64-unknown-linux-gnu.tar.xz.sha256
-sha256  e25668477083d6a9ddb87b9beb9c00742225f38233ccb4bfba3afa7a07427f52  rust-std-1.99.1-aarch64-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-aarch64-unknown-linux-musl.tar.xz.sha256
-sha256  2f3eb0d0610e2b7f6b2121d106e2490ac648decfa0c09b30873bdfc60de6c1ab  rust-std-1.99.1-aarch64-unknown-linux-musl.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-arm-unknown-linux-gnueabi.tar.xz.sha256
-sha256  fb93e9715ef14ed17fd6922dd200d14cfe855b46c4fa1e8a03ee85ca75646022  rust-std-1.99.1-arm-unknown-linux-gnueabi.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-arm-unknown-linux-gnueabihf.tar.xz.sha256
-sha256  32278298365b7b78cf5b67ec34bf5e11821679dfea8a6d867725af860c4cbe50  rust-std-1.99.1-arm-unknown-linux-gnueabihf.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-arm-unknown-linux-musleabi.tar.xz.sha256
-sha256  f66cb84ada451344f46757c72d1bfa5a34e8f174affe67b7fa9c3b2d8a033e26  rust-std-1.99.1-arm-unknown-linux-musleabi.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-arm-unknown-linux-musleabihf.tar.xz.sha256
-sha256  74adeec515565c17242c8fafedbda40a30a49f85e9510fc60013cbc539f83782  rust-std-1.99.1-arm-unknown-linux-musleabihf.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-armv5te-unknown-linux-gnueabi.tar.xz.sha256
-sha256  16147e552d542b300e5068075ef0e38600e989816e794afe18e34b6247192598  rust-std-1.99.1-armv5te-unknown-linux-gnueabi.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-armv5te-unknown-linux-musleabi.tar.xz.sha256
-sha256  34e0afee32cf40fac1283c2a4c71c265a93973b4df1a774889e89de138bd510d  rust-std-1.99.1-armv5te-unknown-linux-musleabi.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-armv7-unknown-linux-gnueabi.tar.xz.sha256
-sha256  d9f8155889cd3f4fc36ac35dd1ec357c46ae9cade0b106aca03e272b005e0823  rust-std-1.99.1-armv7-unknown-linux-gnueabi.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-armv7-unknown-linux-gnueabihf.tar.xz.sha256
-sha256  53fdf6581a24f510def5173813a0d23518a8cde547b9fbf4876499f19feda18c  rust-std-1.99.1-armv7-unknown-linux-gnueabihf.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-armv7-unknown-linux-musleabi.tar.xz.sha256
-sha256  eaf5ee2b0948e18e586af42aa9aeb0e8e5aba515bc2d862bf0d23dc59569a8a9  rust-std-1.99.1-armv7-unknown-linux-musleabi.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-armv7-unknown-linux-musleabihf.tar.xz.sha256
-sha256  edccfaef9195cb74b5c33541e587629f92433f59fb5e4bbb7b8293f966ecd60a  rust-std-1.99.1-armv7-unknown-linux-musleabihf.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-i586-unknown-linux-gnu.tar.xz.sha256
-sha256  0a0d01938461c2cea3d9771f6a2f9b0bc42e8adbf5b45ecb9cb92b5371688ddf  rust-std-1.99.1-i586-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-i586-unknown-linux-musl.tar.xz.sha256
-sha256  df81795fc9a09a75f3387ede4b17a10bcfb55ab04a8e358d05172479683bec8d  rust-std-1.99.1-i586-unknown-linux-musl.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-i686-unknown-linux-gnu.tar.xz.sha256
-sha256  8abb74feac06cfb0d3de4e27301adb05f740661c7d6fb154528906202157ae15  rust-std-1.99.1-i686-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-i686-unknown-linux-musl.tar.xz.sha256
-sha256  25df5dae9ead02745f709ed133f09700abdec5eb7a8027e08bb41aefb1a451a1  rust-std-1.99.1-i686-unknown-linux-musl.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-powerpc-unknown-linux-gnu.tar.xz.sha256
-sha256  25d05cf16db111ecfe7dd8e1a3d61d144f2348e87dafeb07ff3cf402e3196cfd  rust-std-1.99.1-powerpc-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-powerpc64-unknown-linux-gnu.tar.xz.sha256
-sha256  58f8526a50eb47eb106130a29e77c97e3c5fd60af41e8a16a63d39673f9aa33d  rust-std-1.99.1-powerpc64-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-powerpc64le-unknown-linux-gnu.tar.xz.sha256
-sha256  4bfb8ca55cc13f11addc5782a946b360b78888a18c8e315635b822f961f553c6  rust-std-1.99.1-powerpc64le-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-riscv64gc-unknown-linux-gnu.tar.xz.sha256
-sha256  0fe2aa8294281e16886a101466160ec460ed99e51c8af11e1c76f88f8bd0de6b  rust-std-1.99.1-riscv64gc-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-riscv64gc-unknown-linux-musl.tar.xz.sha256
-sha256  59797f5c7c87ef38c1d202576cb6fb9c6423730d8efcaf2fab7c367d2d878a39  rust-std-1.99.1-riscv64gc-unknown-linux-musl.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-s390x-unknown-linux-gnu.tar.xz.sha256
-sha256  a5e394a3d85c6888f016abc9ac02dceadc6eb8a7216b8a5ba863d6cf649766ae  rust-std-1.99.1-s390x-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-sparc64-unknown-linux-gnu.tar.xz.sha256
-sha256  c73df3e84bba70fa87151ead94aac7848fee8334f16526bc2f97d20372b327ae  rust-std-1.99.1-sparc64-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-x86_64-unknown-linux-gnu.tar.xz.sha256
-sha256  109b074225bf5b9ea3820890876bfdf4ed161adbfaf94b2b4b5984c85ee5d958  rust-std-1.99.1-x86_64-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.99.1-x86_64-unknown-linux-musl.tar.xz.sha256
-sha256  1dd241eaeb19ff3b5180461c77bdee93d6cafc669eda9de834e7c06b0ec3ca95  rust-std-1.99.1-x86_64-unknown-linux-musl.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.100.1-aarch64-unknown-linux-gnu.tar.xz.sha256
+sha256  480fe52727ce7372f0b2597c24e462bb3f25d1dc534a05c3e003cf7254e69153  rust-1.100.1-aarch64-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.100.1-i686-unknown-linux-gnu.tar.xz.sha256
+sha256  fef1da313a62075dc00e4302a278c2655ca56b248e7e2c0859b062e7a12f7fea  rust-1.100.1-i686-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.100.1-powerpc-unknown-linux-gnu.tar.xz.sha256
+sha256  e2d976819a5c8f9bec0032dfd588bad15cce08d3a9b4060b04fcfa30447f156d  rust-1.100.1-powerpc-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.100.1-powerpc64-unknown-linux-gnu.tar.xz.sha256
+sha256  3b904fcb41c131f73c6e51df2d73c8a97a674b78571a32bc4e7c1eb8a31efa19  rust-1.100.1-powerpc64-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.100.1-powerpc64le-unknown-linux-gnu.tar.xz.sha256
+sha256  a9abc11f5bcfa820ab1e37ff0adc851e6ae146d307807d765c877945c3d1a47d  rust-1.100.1-powerpc64le-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.100.1-riscv64gc-unknown-linux-gnu.tar.xz.sha256
+sha256  ab968dbf14d353ae12646657ca480214c58f9cd6934f4668be5f5f7dae465291  rust-1.100.1-riscv64gc-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.100.1-s390x-unknown-linux-gnu.tar.xz.sha256
+sha256  44a605516042e7dfb329c0b8b37d6c7e94fd5bdcebd3be8422781782ed617a90  rust-1.100.1-s390x-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.100.1-x86_64-unknown-linux-gnu.tar.xz.sha256
+sha256  cf0d1dc00dbccc0bc63ec0bdb3da8bafe3e969cb3fbfa36dc5e6205467a50fea  rust-1.100.1-x86_64-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-aarch64-unknown-linux-gnu.tar.xz.sha256
+sha256  0d3133492cb063e54073458f05dc59d7ec05a944f6942f47854b6aef74b6ec26  rust-std-1.100.1-aarch64-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-aarch64-unknown-linux-musl.tar.xz.sha256
+sha256  af15016b12ee0e63c54c6142c4dd141a6cdbd98cba2ccecbc1e1ab22eadc7353  rust-std-1.100.1-aarch64-unknown-linux-musl.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-arm-unknown-linux-gnueabi.tar.xz.sha256
+sha256  0a03c398578588b88a7dcc1099f81f2e98430f045c602350f11f536c27338d89  rust-std-1.100.1-arm-unknown-linux-gnueabi.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-arm-unknown-linux-gnueabihf.tar.xz.sha256
+sha256  e7cbc8629261e5117d395c9c7421d4b988c01786a989d1e7ca9f076c3cf55292  rust-std-1.100.1-arm-unknown-linux-gnueabihf.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-arm-unknown-linux-musleabi.tar.xz.sha256
+sha256  029f894245df1af1747f174cc5a037e2892873350cd39eb393b8b564f4c31cdd  rust-std-1.100.1-arm-unknown-linux-musleabi.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-arm-unknown-linux-musleabihf.tar.xz.sha256
+sha256  ad067f49ea93c591804066de31870bf07afe60e6404512b237c54f0729249b82  rust-std-1.100.1-arm-unknown-linux-musleabihf.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-armv5te-unknown-linux-gnueabi.tar.xz.sha256
+sha256  ab84b9b21aed0cf48c72971a8cac6a09ecc8196d445d0cb129acdf57da7ba2bb  rust-std-1.100.1-armv5te-unknown-linux-gnueabi.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-armv5te-unknown-linux-musleabi.tar.xz.sha256
+sha256  16d0a80c0d2c2cb31823b6e3e5958b705dc1c66bb5f5a145c96cbede2e074774  rust-std-1.100.1-armv5te-unknown-linux-musleabi.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-armv7-unknown-linux-gnueabi.tar.xz.sha256
+sha256  6a2583811d76e1d4e4e3feacf79a3988353be5097e4e62b64d49a2fa406d9e1e  rust-std-1.100.1-armv7-unknown-linux-gnueabi.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-armv7-unknown-linux-gnueabihf.tar.xz.sha256
+sha256  2b5b51b72e43eba1bcffd54e7dd1a2942309a9df41cdaa0966ed4ddafd45bdc9  rust-std-1.100.1-armv7-unknown-linux-gnueabihf.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-armv7-unknown-linux-musleabi.tar.xz.sha256
+sha256  8d858a52d6d42daec32b21eb5f65c06eb2490d9841a21a3eafb8d1c73d9fd9d8  rust-std-1.100.1-armv7-unknown-linux-musleabi.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-armv7-unknown-linux-musleabihf.tar.xz.sha256
+sha256  98c1d4a30cbb764d30b1448b91eb2238d66cbecf2574a5674af749212f8972f9  rust-std-1.100.1-armv7-unknown-linux-musleabihf.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-i586-unknown-linux-gnu.tar.xz.sha256
+sha256  bc552060f395324d5d63c3c2913d39d9d78cd81ccfdbe0d44f1dbcf7dce6f34f  rust-std-1.100.1-i586-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-i586-unknown-linux-musl.tar.xz.sha256
+sha256  137e2bd7cc4665fe09d4cc67b96fdf6d51cab6b1695c326eefe95c11239f1ed3  rust-std-1.100.1-i586-unknown-linux-musl.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-i686-unknown-linux-gnu.tar.xz.sha256
+sha256  886ccdf09509dfed05f40ec33eba7864a1a4a7c97d4a33ae57e5212d64c13b31  rust-std-1.100.1-i686-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-i686-unknown-linux-musl.tar.xz.sha256
+sha256  441c229b2c47e2dfdc2559474e675f313e5813b1606d37278266e9cd45d0cbce  rust-std-1.100.1-i686-unknown-linux-musl.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-powerpc-unknown-linux-gnu.tar.xz.sha256
+sha256  b8cbdc439b3827605fd4ef544167cc72bb00cfd90df2be4033852800eca87801  rust-std-1.100.1-powerpc-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-powerpc64-unknown-linux-gnu.tar.xz.sha256
+sha256  0d46d541aad5b9b56fcb3d5b2e250fdb282b680ec08ac083f123354cb55cc884  rust-std-1.100.1-powerpc64-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-powerpc64le-unknown-linux-gnu.tar.xz.sha256
+sha256  2f6b1e03bca8c5c4c5c59de37c626365fedbd904508f8ed74e0ff230bb5248ea  rust-std-1.100.1-powerpc64le-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-riscv64gc-unknown-linux-gnu.tar.xz.sha256
+sha256  e4f3c7fcada558ca31d80aed742affe7da8d03780007a1537f18f2c74decfa28  rust-std-1.100.1-riscv64gc-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-riscv64gc-unknown-linux-musl.tar.xz.sha256
+sha256  0748605822f887827b6f8ff1dd52af841d9ace2f196b5216fb234f10cdb28189  rust-std-1.100.1-riscv64gc-unknown-linux-musl.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-s390x-unknown-linux-gnu.tar.xz.sha256
+sha256  07a795315cbd163f50a9bcf2af8f3370e85a736db281481207552b63a30f0c5e  rust-std-1.100.1-s390x-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-sparc64-unknown-linux-gnu.tar.xz.sha256
+sha256  e08108805c1140e17142baa356b7d25c3e57129eba79ab246c1534bd0f40236d  rust-std-1.100.1-sparc64-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-x86_64-unknown-linux-gnu.tar.xz.sha256
+sha256  27c6ff8ce7d6a968dc98c74e0c214a92a1e7b61d7c2b027189040bc649a4bdc1  rust-std-1.100.1-x86_64-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.100.1-x86_64-unknown-linux-musl.tar.xz.sha256
+sha256  077a34ee391534782ff4b33e7d47f9517f694b92ae7c60e2a8526cce043da8ad  rust-std-1.100.1-x86_64-unknown-linux-musl.tar.xz
 # Locally generated
 sha256  62c7a1e35f56406896d7aa7ca52d0cc0d272ac022b5d2796e7d6905db8a3636a  LICENSE-APACHE
 sha256  b71bd43a069ca0641a9ecfe585ca7b3c53b5cc1608f8b68321168698e28b5ea1  LICENSE-MIT
diff --git a/package/rust-bin/rust-bin.mk b/package/rust-bin/rust-bin.mk
index dd6f031d1b..892e696e53 100644
--- a/package/rust-bin/rust-bin.mk
+++ b/package/rust-bin/rust-bin.mk
@@ -6,7 +6,7 @@
 
 # When updating this version, check whether support/download/cargo-post-process
 # still generates the same archives.
-RUST_BIN_VERSION = 1.99.1
+RUST_BIN_VERSION = 1.100.1
 RUST_BIN_SITE = https://static.rust-lang.org/dist
 RUST_BIN_LICENSE = Apache-2.0 or MIT
 RUST_BIN_LICENSE_FILES = LICENSE-APACHE LICENSE-MIT
diff --git a/package/rust/0001-rustc-main-drop-unused-dependency-lint-expectation.patch b/package/rust/0001-rustc-main-drop-unused-dependency-lint-expectation.patch
new file mode 100644
index 0000000000..bbe1ec2281
--- /dev/null
+++ b/package/rust/0001-rustc-main-drop-unused-dependency-lint-expectation.patch
@@ -0,0 +1,50 @@
+From 67ae82bb57903f3ee1b7eff3a0523309dfd1c600 Mon Sep 17 00:00:00 2001
+From: Mark Rousskov <mark.simulacrum@gmail.com>
+Date: Tue, 29 Sep 2026 08:13:20 -0400
+Subject: [PATCH] fix unused dependency lints in rustc-main and sysroot
+
+Cargo 1.100 collects unused externs as JSON. This leaves rustc-main's
+expectation for unused_crate_dependencies unfulfilled because rustc
+emits no diagnostic for that lint.
+
+The sysroot crate is intentionally empty. It declares proc_macro and
+test to include them in the sysroot, so Cargo reports both as unused.
+Bootstrap sets Cargo's build.warnings to "deny", making either warning
+fatal.
+
+Backport the rustc-main and sysroot hunks from upstream. Drop the stale
+expectation in rustc-main and allow cargo::unused_dependencies in the
+sysroot manifest.
+
+Upstream: https://github.com/rust-lang/rust/commit/daa24324904fa6aa460a22de733068c8dcb0323d
+Signed-off-by: Sebastien Laveze <slaveze@smartandconnective.com>
+---
+ compiler/rustc/src/main.rs | 2 --
+ library/sysroot/Cargo.toml | 5 +++++
+ 2 files changed, 5 insertions(+), 2 deletions(-)
+
+diff --git a/compiler/rustc/src/main.rs b/compiler/rustc/src/main.rs
+index 17f768f6dc54a..6609a19fa9e34 100644
+--- a/compiler/rustc/src/main.rs
++++ b/compiler/rustc/src/main.rs
+@@ -1,7 +1,5 @@
+ // We need this feature as it changes `dylib` linking behavior and allows us to link to `rustc_driver`.
+ #![feature(rustc_private)]
+-// Several crates are depended upon but unused so that they are present in the sysroot
+-#![expect(unused_crate_dependencies)]
+
+ use std::process::ExitCode;
+
+diff --git a/library/sysroot/Cargo.toml b/library/sysroot/Cargo.toml
+index 10562389d62d3..cef5532857b5e 100644
+--- a/library/sysroot/Cargo.toml
++++ b/library/sysroot/Cargo.toml
+@@ -32,3 +32,8 @@ optimize_for_size = ["std/optimize_for_size"]
+ panic-unwind = ["std/panic-unwind"]
+ profiler = ["dep:profiler_builtins"]
+ windows_raw_dylib = ["std/windows_raw_dylib"]
++
++[lints.cargo]
++# We expect some of these dependencies to not actually be used since this is
++# just an aggregator crate.
++unused_dependencies = "allow"
diff --git a/package/rust/rust.hash b/package/rust/rust.hash
index 7f50507e1b..283fc4ab5c 100644
--- a/package/rust/rust.hash
+++ b/package/rust/rust.hash
@@ -1,8 +1,8 @@
 # Generated with utils/update-rust
 # Do not edit manually
 
-# From https://static.rust-lang.org/dist/rustc-1.99.1-src.tar.xz.sha256
-sha256  6451598a99e77f07571960f6b21d577399d3a30f33e80cbd2e3a4aae6535d265  rustc-1.99.1-src.tar.xz
+# From https://static.rust-lang.org/dist/rustc-1.100.1-src.tar.xz.sha256
+sha256  0478d9d8c0e462dfc51bc277c77dab80de8f93d83a39ad8f258bf92e6678a5ad  rustc-1.100.1-src.tar.xz
 # Locally generated
 sha256  62c7a1e35f56406896d7aa7ca52d0cc0d272ac022b5d2796e7d6905db8a3636a  LICENSE-APACHE
 sha256  b71bd43a069ca0641a9ecfe585ca7b3c53b5cc1608f8b68321168698e28b5ea1  LICENSE-MIT
diff --git a/package/rust/rust.mk b/package/rust/rust.mk
index 6a9a409058..3516806fd9 100644
--- a/package/rust/rust.mk
+++ b/package/rust/rust.mk
@@ -6,7 +6,7 @@
 
 # When updating this version, check whether support/download/cargo-post-process
 # still generates the same archives.
-RUST_VERSION = 1.99.1
+RUST_VERSION = 1.100.1
 RUST_SOURCE = rustc-$(RUST_VERSION)-src.tar.xz
 RUST_SITE = https://static.rust-lang.org/dist
 RUST_LICENSE = Apache-2.0 or MIT
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
