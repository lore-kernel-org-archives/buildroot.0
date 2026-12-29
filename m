Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF3D606A684
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 09:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PF5Ebhv1;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=smartandconnective.com header.i=@smartandconnective.com header.a=rsa-sha256 header.s=selector1 header.b=ktGe5CTs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6E5D480607;
	Tue, 29 Dec 2026 09:14:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1et_GNFWGg-P; Tue, 29 Dec 2026 09:14:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 076288070E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798535657;
	b=S06Ee1MFhypLKegl2ITHnYNb1YUGMacz2RTp6EszMGAc8IaOBllcx4/hx9gvOv6luRc+
	 1sLEhZ/cE/Ge4A+SPJwQtlN4naOGTO7TGrTz7Fd5fBcrJFcBi8awzKhgyCy1/Bbb/GMVe
	 mUnzchhbpWuyAXGSltlO3l8Ng9XjuBl63H+idmvXtBnVTEIb+kGNAdcsfvnesNf9RNcuR
	 9SxzpAyZBACCZidpj6hoT0pcgJtl2DFZpw7AElHiDhsVepzEmETE3pk5NjbVGhbB+gdh5
	 +TJstEB2OK4076n+aR7m14HV33hn5vHMPh6sULnI5lCOzgxEJZib1gMp/CkYGSZr6YQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798535657;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Thread-Topic:Thread-Index:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-ID:MIME-Version:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Myp9737c/xVOOsU4QVrTJCJ+x+xyk5EMzwJ0vvnJrIQ=;
	b=a+hXMEXMeftnv61GbKse7vHwN274wW8IiG1OvQjLz3C0k5YhShDPk8peIpmJ0RwrtZGD
	 WUWfrt8nFaXUxuXdZpVZi9jSUJ0Wpf/WxSiFU58vtuHbCTNTGmIxEBZ5Dp2pO4wlSQ5BJ
	 kIs/m6/q2mPYEV6h9aFP217JpfV22n3AA/2VDze3Rx26hb4z7gEq69RiIDlm5jCcyEofk
	 /1IyDlx0+Zdds05OTECyZdaOWLyXN+k4viejkhqhW/VwMii/xgcrfVo183YDP9XJhMkyt
	 X5zmUOoALlY/t8ptLDWVq+KnhB1wCYHmxsIqU21zDVVU/gAaGvCFS39QDh9/0jxQFLQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798535657;
	bh=Myp9737c/xVOOsU4QVrTJCJ+x+xyk5EMzwJ0vvnJrIQ=;
	h=From:To:CC:Date:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PF5Ebhv1vhv6ps0litm+vgYeAd5fOBp+Xp9Brc1R3I8Q4NhFQzxY/ppBLbWFq2+g/
	 lNUOsbNXvus1u1cmJQFon3aqQOIfPyLydPNuNTehsCfiKDYf43zFPGYicHYUyZFrJu
	 apnMhElV0+GsP5RMEGrMmf4trxBxTqi13cPCzG0Gua1pKuyGfThSvRc+luYDjhVWWB
	 uL15vkTM+wsCUKEppoE7W+l8ZUSuv9+DoErJu786lOKtzTiG/zJoO5MWLSG47B44UE
	 CGEyeETrcDE9C5Fjb2cL/TvGxvTPp4Ydyl0zWNGoBaL3XfrR+MLJKumTNlFMNFOU4x
	 7CzNUsm1tWIuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 076288070E;
	Tue, 29 Dec 2026 09:14:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 08114D3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:14:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E1A4D40355
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:14:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SqN7UdnG2842 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 09:14:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D98D240311
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::1"
Received-SPF: Pass (sender SPF authorized) identity=helo;
 client-ip=2a01:111:f403:c207::1;
 helo=mrzp264cu002.outbound.protection.outlook.com;
 envelope-from=slaveze@smartandconnective.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=smartandconnective.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=smartandconnective.com header.i=@smartandconnective.com
 header.a=rsa-sha256 header.s=selector1 header.b=ktGe5CTs
Received: from MRZP264CU002.outbound.protection.outlook.com
 (mail-francesouthazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D98D240311
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=smartandconnective.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tVWtBNRsZi6/m/ImYClTDC42xuqARBzCT2JWMenm1rk=;
 b=ktGe5CTsskHrVRDwEfGKdZxl2I+nBvZQWUeQrHmnVIqmH/R+qya8ynWZZUNATIEcYFYpqTdeusvjGp93tsqEeLedIDcq/XnfozYikV2vISGn1owIXxkdR64cVsMwBWs/oRR493VDMjarWpi7NuG+sNJUQKEz7WrK088L9Fc5QUS3YIr6VA3CSBDvW9Dsox2kx0kkaPwumHgumBc1ClQwtO5mdMbJBpuapLZXSHViUUhGmybNHQSwGjX/wLMsximbSDFFJCgmAbgZnFH5/TBH56PKYXfpgGCLpTH185KBokgJbuKQ/7ZWZByHQGZx3KowDtcpr8OhEL/FTdBUmluJAw==
Received: from MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:23::6) by
 PAZP264MB3414.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:141::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7; Tue, 29 Dec 2026 09:14:04 +0000
Received: from MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM
 ([fe80::8b80:947d:34dd:b1d1]) by MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM
 ([fe80::8b80:947d:34dd:b1d1%4]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 09:14:04 +0000
From: Sebastien LAVEZE <slaveze@smartandconnective.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
CC: "buildroot@buildroot.org" <buildroot@buildroot.org>
Thread-Topic: [Buildroot] [PATCH] package/pkg-cargo: add HOST_* variables for
 target build
Thread-Index: AQHcplUNRQkdTrEt80iyVGgZmm6GNbdrgeeAgAobU4A=
Date: Tue, 29 Dec 2026 09:14:04 +0000
Message-ID: <651c55b405186b6a7651cf1e883790d4550f858c.camel@smartandconnective.com>
References: <20260225124832.3969166-1-slaveze@smartandconnective.com>
 <20261222225339.1490738-1-giulio.benetti@benettiengineering.com>
In-Reply-To: <20261222225339.1490738-1-giulio.benetti@benettiengineering.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=smartandconnective.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MR1P264MB3425:EE_|PAZP264MB3414:EE_
x-ms-office365-filtering-correlation-id: 8983f0a1-c389-4b19-0e59-08df658c15d2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|18002099003|22082099003|38070700021|10067099003|261021121427099003|261021135927099003|261021133027099003|261021123027099003|261021130227099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261026130827099003|261022113327099003|261026135527099003|261022115727099003|261022075727099003|261028144727099003|4143699003|56012099006;
x-microsoft-antispam-message-info: ozdAQM/IpSr4YcFTR1PCciS+KjZ1eJrlY37mWPPasXlBbG+quaPSftmkxFCqiZGKmZDrvvhkwWkCgmorT8dDCFI6mBo3ug4wU0p9e6KSRsagLxCIcmr1aUxVo134wlrsGHQvVYGYAmm7rfofAH5RxJwk8i2F6swJ1uLG/NTk0DLwI6+fGfPjCwW6mjT1D+Gzr/BUp75aKe+b+H7t+5jm+glkDMoKnQ47K2z4ZbgRkb4bCiyza4S7Q1jPV09tF+J+vDhwMAEye0IfkfQVuH/OcASftCRDkqE+Thm0Hgr8KvherPSHegz+RZc3fUOcheijv6TjlQdhymupoTXKAvyMZ/rB5abnIJkMDcSS0l8e/GyJxHg3xwW2wfxaEBhwotbyJlWH2qHipYBzIip0A3zN12eJOhIHpjqiP+qSgTqApH3ZE8U750yOSyFJRZN8oIeqUawgIILulVT0jDCtXojZ+mALremFoZFrMprOVcYsvP6C65PzFMnHqIGC1qvFwm2XuRBiUyv/9lT052yeyrxlrrRotyVtnLsM3KJgPMel0rSNyzohPnzuHKYP4t2n97FuFGXcqZagX4FDo9ib7exqjGcQA1VARULzpIZWlba0EuQ4Fhvm/1JVCK2UsLRSZL8/MQ0004J9Bso4T+iwViDMGzDCJUXq7/EmO9r/7vAipIjLs3+D9CKOrV9zY/d4Th4lspnCVxsrQO/eouNCVRttVGac1MpgGMj3qrgpMRo4jQQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261021135927099003)(261021133027099003)(261021123027099003)(261021130227099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261026130827099003)(261022113327099003)(261026135527099003)(261022115727099003)(261022075727099003)(261028144727099003)(4143699003)(56012099006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cWNndWM3Q0J4K2hwQ2Q5WTlmMFFoRGUzZDJaTTNDODFQZzdhSnJSTEtHYWJS?=
 =?utf-8?B?U2ZRdXNDNFVaaGJpTmwvQW4xZzhMeFhVdDZTWlB0SXY5OE15ZldZZ0FMRlB1?=
 =?utf-8?B?SHRxbVdVdVhEcFRBa2h0VlVyNTZrQ0NQckNERU5BNWVtVWhOYktTOXhCUXY2?=
 =?utf-8?B?QStobnJyZGtJWU1CYVdtSHYxNk8xYUt5MGRwUWZLb3hhNXpuRnphT0c1NGt2?=
 =?utf-8?B?eDE1amdvSHBTVVZzb096MllIRnVjT0pSenZTTFNUNjRBVVB4OHdoRzZnMDFn?=
 =?utf-8?B?YmVJQVVyaWE5VXRhcG11NnpqYXRZeTZHYzNBZzJrL2loSEEza0gvZ3Z3YlJn?=
 =?utf-8?B?S2JBVlJlV3JRUlZBWE0rZjBtenJTVE1vZXM1blBLQklnaGdybGduKy9xYzM0?=
 =?utf-8?B?VFRHbWxESkpZYlRWcVcrcUxnMEQ0YzFNUDhqMFZwZXRDV2VyR0U5bWVKZGth?=
 =?utf-8?B?bkJHTzQ3TVg5ekJPRll3UllEU2M4Y0tVbm1iL2xoQUpEbmwrSlM2SVl4R3FT?=
 =?utf-8?B?bVlPUlUxbWROY1B5Q3R1RGF6Q1Z5V3NkNjdJNUpQNm1SYjR2b01Cd3ErR2NL?=
 =?utf-8?B?a1p5RTFzNTZscnlKbkFFWDNFbFljaWxkNFZoMFVzQlFpWFo1aGxnaWZlUVVr?=
 =?utf-8?B?a0tYS0ZNUHAvWTdaNWtMelVMRTVtaktJYjhJUkhKN0E4TEtBd0t0eFB3TW5z?=
 =?utf-8?B?MkZ4T1ViajNVOUpsTG9XdnU2K0dOdE1oNWlwbVBZWUp4eC92bTJTeFdJV2dJ?=
 =?utf-8?B?QktPU3ExN2xaYkdXeC95dTlZOUVrVVVubVB0N0MyTkJmL254dWlPRE5hU21r?=
 =?utf-8?B?Q2dGNzduWUJZeDNLbXRCSFZNK05RcEh6eGhwbTl0RnYrVU1zTzdwQytsMC9y?=
 =?utf-8?B?ZnFQU2dNNUhvdUtsZHpJcGw4bXFscUhIQnlCSGFDM21OVnlOZnpHdE44b0cz?=
 =?utf-8?B?d0lma2NWR1JNWnhvMEJDYS8zT3JlOEVJSHRZNnAyMDVXb1pIMnFhUG93Yjk4?=
 =?utf-8?B?SDFwTlZ6VzBwa1Rqak50dmlPOEoxRm52SnVCbzFDNmtJY2tGTUNUV3hmZnZ3?=
 =?utf-8?B?ZlJyNE8wS2RuMmYrYWRWWXlOZHJXblkxbk1mQXpzOVFEL2RJMytGSHRoWmZo?=
 =?utf-8?B?SHNYajFnZ3R3NXBsbS9ycWVlQVpGZWNibU1wYVEwT0dZa3hTQU9GOHF0OUht?=
 =?utf-8?B?SjJ6TTVFTXNVSkZQYThhK3FrTURRSitoWklGNGcwbk8yK3ZhV3dkdnA5MmdN?=
 =?utf-8?B?Nk1aTGZIdjRkd2RQdXJWMjNBbUxXd2prbTVlbWlYQTlyMU9UTEYveW5jc3pE?=
 =?utf-8?B?M1IzYmQyR1dzZ0VVUzFRc002bVU4NGxMZ1pONmhZNHpUSmZUbGZZNjk5Wkta?=
 =?utf-8?B?NVNpNFlVdzkxK05tTzFnQWZkRmpJbHphSVFSN2ZZRzdUYktUY1VQRjlGRFZ1?=
 =?utf-8?B?MkpnMmFYa2MwWlhRcjBaUGsyeThYQWJ3WjBzSzdxa1hGM3JvZHFWN0dVQ1hF?=
 =?utf-8?B?QzF4S2h3VFE1YStiQzJBY0ljcVBWaFNTK0ErOEF4TUt3OEtDMlZrSlZzeUk2?=
 =?utf-8?B?Z2hpNlA0Yk9mT0VTcnQyOXJScm9jSHRxOSsxd1d6UmVObUhpVVhGNFloU29P?=
 =?utf-8?B?QjhOV1ZlT05UTGpKMWsxZlZhNXlsQmdrLzNpOUIrOVRiYkNPTG81WXd1dUc0?=
 =?utf-8?B?MkFHLzB0YldwV0VCaVBKdFJsMEFYMDJ3TDBGMlNxbFBkakpXT0NLd0JNN3Vx?=
 =?utf-8?B?RStIWVJJU2NEdThVVUo4OUtINE12ZlFnQWx2L0VobVM4b005L2E0MTlUT1hI?=
 =?utf-8?B?OG5EcTZMeFJPc1FSc3pzNWxDam1PNEorUzdrY2g0K2tyYlMyZ3R2YnhQWWYy?=
 =?utf-8?B?N2s0TUg5a3JNanhUbWNwa01mUXQyRFVra0pkVW1NcmZOSXFUNUhWeEdiR3Zs?=
 =?utf-8?B?WHJYTThFT3dxR0RGNmc3b3ExSDNwYmlpZ3l6V0NaWDF5QUVlaENTOFRmOGEw?=
 =?utf-8?B?SHNRZ0E1OVNDY0VVNjB6TXY4dTV0WWlCSHdJRG9vRzZlN2hQMjh0YzVpSE9H?=
 =?utf-8?B?V05FTlJNT0R1bjB3NWkvWkZsakhVWnhBaEFObDEvMU14M1NmUEJVQ2MrUzBa?=
 =?utf-8?B?UXJNTldmM01IS1JjQ0FFK29xek9GWUNCTWhwME9OVnp1c3VCN2Fsak5GT1BZ?=
 =?utf-8?B?VHRVNkljc1pnZnNFaEQvTm9JbStLOHpNTFlWaC8yWUZOdzNKblhkZ2RuR2VY?=
 =?utf-8?B?d0FGRkpzcC9iRWRQdmJUNUFNODR3UGsxQkF6TWNZRXRqa0J0VmRwWC9WcHJl?=
 =?utf-8?B?OE5tRkRnYlRmZWVKRWlpWjVUNXVGUGI4WVhEQUdFTmNhc2JwSnZxUT09?=
Content-ID: <D9F2C3A21B3A484BB8D862729EEB13C6@FRAP264.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: smartandconnective.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 8983f0a1-c389-4b19-0e59-08df658c15d2
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 09:14:04.5789 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7f3dead9-eeef-44dc-ad5d-e14fabd26082
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZNibxec00Cp8XZoz7tzCqmdnk/bZ+5r6GgPgihO4LYojN9kVPVCbQ6jlQeelfjQxN08IweLWRYSv6E9zZehXKvrAYVeNdyXcLMPwiTJvxng=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAZP264MB3414
Subject: Re: [Buildroot] [PATCH] package/pkg-cargo: add HOST_* variables for
 target build
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgR2l1bGlvLAoKT24gVHVlLCAyMDI2LTEyLTIyIGF0IDIzOjUzICswMTAwLCBHaXVsaW8gQmVu
ZXR0aSB3cm90ZToKPiAKPiBJJ3ZlIGJ1aWxkIHRlc3RlZCBiYXQgb24gdG9wIG9mIGN1cnJlbnQg
bWFzdGVyICgwMzM0OTZlM2I2KSB3aXRoCj4gYm9vdGxpbi1hcm12Ny1nbGliYyAoNjQtYml0IGhv
c3QsIDMyLWJpdCB0YXJnZXQpLCB3aXRoIGFuZCB3aXRob3V0Cj4gdGhlIHBhdGNoOiBpdCBidWls
ZHMgaW4gYm90aCBjYXNlcywgYW5kIGl0cyAtc3lzIGNyYXRlcyAobGliei1zeXMsCj4gb25pZ19z
eXMsIGxpYmdpdDItc3lzKSBzdGlsbCB1c2UgdGhlIHRhcmdldCBjb21waWxlciwgYXMgY2MtcnMg
bG9va3MKPiB1cCBUQVJHRVRfKi9DQ188dGFyZ2V0PiBmb3IgdGhlbS4gU28gbm8gcmVncmVzc2lv
biB0aGVyZSwgYnV0IEkKPiBjb3VsZG4ndCByZXByb2R1Y2UgdGhlIGZhaWx1cmUgZWl0aGVyOiB3
aGljaCBwYWNrYWdlIGZhaWxzIGZvciB5b3U/Cj4gUGxlYXNlIHB1dCBpdCBpbiB0aGUgY29tbWl0
IGxvZywgd2l0aCB0aGUgZXJyb3IsIHNvIHRoYXQgd2UgY2FuIHRlc3QKPiBpdC4KClRoaXMgd2Fz
IG9yaWdpbmFsbHkgb24gcHJvcHJpZXRhcnkgY29kZSwgYnV0IGJhc2ljYWxseSBhbnkgYnVpbGQu
cnMKd2hpY2ggcHVsbHMgc29tZSBDIGxpYnJhcnkgbWF5IGR1cGxpY2F0ZSB0aGUgaXNzdWUuCgpJ
IGZvdW5kIHRoZSB4aCB1dGlsaXR5IChwb3B1bGFyIGN1cmwgYWx0ZXJuYXRpdmUpCmh0dHBzOi8v
Z2l0aHViLmNvbS9kdWNhYWxlL3hoIHdoaWNoIGN1cnJlbnRseSBmYWlscyB0byBidWlsZCB3aXRo
IGFybXY3CnRhcmdldC4KCkkgY2FuIHN1Ym1pdCB0aGUgcGFja2FnZSBpZiB5b3UgdGhpbmsgaXQn
cyBhIHdvcnRod2hpbGUgYWRkaXRpb24gdG8KYnVpbGRyb290LgoKPiAKPiBPbmUgdGhpbmcgaXMg
bWlzc2luZywgdGhvdWdoOiBjYy1ycyBhbHNvIHRha2VzIHRoZSBmbGFncyB3aXRoIHRoZQo+IHNh
bWUgbG9va3VwIChDRkxBR1NfPHRhcmdldD4sIEhPU1RfQ0ZMQUdTLCB0aGVuIENGTEFHUyksIHNv
IHRoZSBob3N0Cj4gY29tcGlsZXIgbm93IGdldHMgdGhlIHRhcmdldCBDRkxBR1MvQ1hYRkxBR1Mu
IFRBUkdFVF9DRkxBR1MgY2FuIGhhdmUKPiB0YXJnZXQtb25seSBvcHRpb25zLCBlLmcuIC1tbG9u
Z2NhbGxzIG9uIFh0ZW5zYSBvciAtbWFiaT1zcGUgb24KPiBQb3dlclBDIFNQRSAoVEFSR0VUX0FC
SSBpbiBwYWNrYWdlL01ha2VmaWxlLmluKSwgd2hpY2ggdGhlIGhvc3QgZ2NjCj4gZG9lc24ndCBr
bm93LiBTbyBJJ2QgYWRkOgo+IAo+IMKgwqAJSE9TVF9DRkxBR1M9IiQoSE9TVF9DRkxBR1MpIiBc
Cj4gwqDCoAlIT1NUX0NYWEZMQUdTPSIkKEhPU1RfQ1hYRkxBR1MpIiBcCgpTdXJlLCB3aWxsIGFk
ZCB0aGF0IGluIFYyLgoKPiBCZXN0IHJlZ2FyZHMKPiBHaXVsaW8KClRoeCwKU2ViCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5n
IGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3Jn
L21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
