Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81D5606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 17:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ViKljRM4;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=smartandconnective.com header.i=@smartandconnective.com header.a=rsa-sha256 header.s=selector1 header.b=SWaYrTke
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D4912606F5;
	Wed, 30 Dec 2026 17:23:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qyel8BeL9f2w; Wed, 30 Dec 2026 17:23:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E5993606BD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798651405;
	b=HJ8XBg+IEZBvIRq5ae4hyQpQimvAFRirdlOIGiqUMZ92jUXISFzMz8PTWRLB35Bzxxlb
	 CYHju5l8trDqNUZfCxx0j3k0+OE96zJ4bz/78FvrGdcENL0XTiNUxknX5KipaHFVCQb4U
	 ooAxxy8vt4VXQQCnUCPNoZBV9VEzzYf9hvsxpZJ9zNXP9msrgWTufMLfGtE/vybBO+OJe
	 qSsyG4TwL9jlX7/suFD+Ec2g+ZyrzRMoMqOWe2/7e5AiVUZNe1jtwnyPBmnrBlTA6zcgv
	 GOC0EYuhBm0+CklTibb+nnUXQ1LjkVURT9KqxI2HfA6KksTpZhwrbFsPLifQ7CVDFvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798651405;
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
	bh=ygvI0us8Xvkcorb+nxKmZfZF/Bf9Si65jkmE/BlvP9g=;
	b=DyN204d7qqWJC/IaI1qEQUVJySrlmeSLZMoauTJN30bScWURHoabL7DpPX0+no0u81xf
	 xfdj/oc5TmG1qDOeFetXzsUTTIQ0CWxelY/mm7NRGkV3PYEALAREVfeeTMuJxstzJexPd
	 4QV0YA0LbuDbVWynUvOXG+LVyzktdtc/D3O505m05DjQ+yGG31Ouit/WtuKZSlu+ECoaz
	 9j3aQ4IuA7H0AGCvQjJaUpt2Hpo5NiHZRojKI7C9QIcbi4Hp7FrcTB942zj8yD73Biex7
	 svJhWGUEhlglP/16N76tcrqgBPRmRm9L0fMNmDke4iX8dyaanUWLSVv0zbOdmAWQx4Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=smartandconnective.com;
	dkim=pass header.d=smartandconnective.com header.i=@smartandconnective.com header.a=rsa-sha256 header.s=selector1 header.b=SWaYrTke;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798651405;
	bh=ygvI0us8Xvkcorb+nxKmZfZF/Bf9Si65jkmE/BlvP9g=;
	h=From:To:CC:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ViKljRM4DOE3Dq/bCR/N4ei+BRALLRZJic3L49QX63GTbhs4jHSjQmqlskhCHJQzW
	 RLdqUgR+zHrhPb0WXwLNu124vAqS5WnD1OHYthc02A1tleVfRs3POy0plLfKTW2WQI
	 zVtsPKvoDSDk/Ys0kaMEe8JKHRcU5eulh5neM+blGG3q0Ujtwof2UadWQ7dn4h6ZXJ
	 vvWJ5d0KQaTnVUIhfiwpueUYnZ3GwzaU7RyIps65eErlx7Oys4X7rOQUfzYJ3HBTIT
	 HiFIt2k4Z1EOduOChdjzPs9f7fpDdXJWVmKFxXWKIShUNPDbEfvo04IyOc3iOOWo4p
	 DM/fb6xrxyLAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E5993606BD;
	Wed, 30 Dec 2026 17:23:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C9A933E
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 17:23:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0DE90606BD
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 17:23:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V9ArG2NtpjDj for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 17:23:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6BE9560629
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::1"
Received-SPF: Pass (sender SPF authorized) identity=helo;
 client-ip=2a01:111:f403:c20a::1;
 helo=pa5p264cu001.outbound.protection.outlook.com;
 envelope-from=slaveze@smartandconnective.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=smartandconnective.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=smartandconnective.com header.i=@smartandconnective.com
 header.a=rsa-sha256 header.s=selector1 header.b=SWaYrTke
Received: from PA5P264CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6BE9560629
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 17:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=smartandconnective.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3XzCSiyvt0OB1msFbk7zTGLcgU6LYLLue1auuaIOYv4=;
 b=SWaYrTkexladlXrwxkw7QdCn4WPZH/yMXD2XYdnDh1y6S6zHWNP/FpCEsfth4IvJMDrPQp6AHLPMEZ1Mj+ps7ymjF52UcW3fNKliSIcTbUhvwbvN5bH678E1XyoZtaVtF9rOim3uSebILnsxh9RiRPgR8y2PpBV1v8nvr9OUc1uMBDeYYY5RrBrneycH/IZ/Jq0sfLnpBbX+h3a6omnYEkL0xHvGc3QCWGscneRLqTelP4MIfJM/BY9c9yEqRu1aLCrLpsquu+yKQliGu0Cb+ipAR31hl4uwhxnTRuDlxaLbiq/IBABGlr5h7myAGrGaSsy7ROdp+CpB5LNunYGy1g==
Received: from MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:23::6) by
 MR1PPF30E4313DB.FRAP264.PROD.OUTLOOK.COM (2603:10a6:508:1::217) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 17:23:12 +0000
Received: from MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM
 ([fe80::8b80:947d:34dd:b1d1]) by MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM
 ([fe80::8b80:947d:34dd:b1d1%4]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 17:23:12 +0000
From: Sebastien LAVEZE <slaveze@smartandconnective.com>
To: "buildroot@buildroot.org" <buildroot@buildroot.org>
CC: "giulio.benetti@benettiengineering.com"
 <giulio.benetti@benettiengineering.com>
Thread-Topic: [PATCH v2] package/pkg-cargo: pass host tools and flags to Cargo
Thread-Index: AQHdmIJy2hqOGR/e9EiIa61QvUO7LQ==
Date: Wed, 30 Dec 2026 17:23:12 +0000
Message-ID: <20261230172311.107323-1-slaveze@smartandconnective.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=smartandconnective.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MR1P264MB3425:EE_|MR1PPF30E4313DB:EE_
x-ms-office365-filtering-correlation-id: 4289dd11-136b-46d3-7712-08df669994d2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|376014|23010399003|1800799024|56012099006|6133799003|38070700021|18002099003|261026121527099003|261009223027099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: FD+8Yk6dhE/TndUb+0w4TwPfbdNrYmXOOjgGqnXBWYQN+Tj+7s0xZN3PgAlgJkyBVnelX7gzV+g6NS3EysMIBqezxiddNAfiuoz90YErE03KjBKkDPMjtFSfJnzr6EfAFa2sRTRrGVAdK6nDyzkL2DaVQOfoZyYkVPzMX+iA5SuyMsBAsMR2LRnB9tBw7dcFqdx/A9QEbT4n41I2Rvz0e/Weq471QBnWnLrfc/huzQ3uiEYJ2Qkwjk3CM8es9wKSO16ujAnLH+fRc2rbmMx7oO5WNg2aGU8sS8n85/theMHnQRRvcSpjDN4ks88atf4hK2c0A6qZgosRtNxd9m4NEW2Px+qNrfDfxkh7N8L21bCeXrGzFsxmiKydnnsi1XnrnRER+8ix6kK3OFtJzA1LCL7sEe7HOcHzI9kFi4QAS1tPWhvCcq+zXrKIB5zPJoLVHeFzlny/+NdhMkgXGdlE7Gh+16iVKpI9NhHiXXLoCdLX0fv1Vkxou4BPuzXVexqY+w7bew+soOCaLaD2KBi3XKYSl9by9I/kEImxkqD9JUwVTWpL2DFNbBbAfeWG2zCrq1LYat1Rgro3WRdExZp+qIaotCZJP7iQw2RHXie/QWUtpX+kyxwHvw4lgxi18q/BkHvbDOK9u1akNo5N6oZ6cpCwTIGswmNvBqubv1ZbiXo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(376014)(23010399003)(1800799024)(56012099006)(6133799003)(38070700021)(18002099003)(261026121527099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?gVj0CqZe/yNiF7X8eUFMw+TsdhmnNMK8wzO9Vt0uD/YH9ghoHuiAHI+UiM?=
 =?iso-8859-1?Q?+QbVkL/U1uiS2zoBxSpoERQSZDYfL6whRblSWGEkmfd5COzisgcHidxqj1?=
 =?iso-8859-1?Q?EUhUXkjWpdu/3Px4mpEZM11jD/Y2FZ7PUz7s3JxDiLCnpPvfRgm++JZqsf?=
 =?iso-8859-1?Q?7A/vcdc2S7DS6cMRpgOb5IiLRff+CusbZ26cDDe/D9S57rJdHSQFjqYXUh?=
 =?iso-8859-1?Q?ohZK10rlX0q44yqwhlhmZU71Sfv/rQkxuZn9ky2yJXIQxf9eU0C3rSun1z?=
 =?iso-8859-1?Q?rS34xkzMAdTbXX5GVez1jZBx0QWn/V1EIbl/HM21MYaAodj1Kf/0NbSNE6?=
 =?iso-8859-1?Q?iLMrGLVk8wZavTM05oAeWDTZ80QhDr+muk+TJogNJAddi8JkHLrycdgnWd?=
 =?iso-8859-1?Q?nlpsBTgUw6iNFsghUlkiVEIfJcBrCLnSM5/XcosSbyM5aSpFlwjM+oMZpm?=
 =?iso-8859-1?Q?2e1EETJZsmwMxjQhVubRFjoIU0RQBD8D4IHS+GJSUb2aB5FTox+9+hpwnl?=
 =?iso-8859-1?Q?gKq1oo3dvVO/ZT1frXg8Ic/fEtbPKxUB+lTypUsczGnpBJcBHGmfr17VFQ?=
 =?iso-8859-1?Q?zZIiU5xiE5qhQ9ftMgC1v+TABw0+D3wuCAtO7arinWyX7iPcDpHuYSRnkd?=
 =?iso-8859-1?Q?VLdisLITZNJ+jdCPjd5tVXWbLEbphoCOY3yGuGLkenO5CrPOCaQkXyEaze?=
 =?iso-8859-1?Q?x+IUs9LLi9tfvki6e2frL7nD32AL+I0rDMIUoWBLGhCNqXqT+s+6r0tpPz?=
 =?iso-8859-1?Q?YQ4de3fjDkAzUw6iskbAW/fO54v7Hx/SjBSfyI/nFnqSKnHnx0y/KdUjwT?=
 =?iso-8859-1?Q?zJCiLWqSD84ouuP8iA6GgykbEoKPou8iJDZ2TglfujvYvIh5ElwkoUbz3i?=
 =?iso-8859-1?Q?X4ovi/DOYgNkL07mKFVKO+0y+ST46SJdus9TZuezMCcqH672TWlhYlnXc4?=
 =?iso-8859-1?Q?tCjKaewGuHQj8ZkrtBpRXJli5sINooGYp8eo7W/ERWdPVc/L9JKET0m7oM?=
 =?iso-8859-1?Q?LgrlCi7LfCi49KxvGr+Ri6zoRd01hQ5vs481d9mgT4NOfMhiGo3Kzbuu2N?=
 =?iso-8859-1?Q?sSbQYLJ9dN+oLGnDrVt4APFpb2YUdfbQcqNoUpFNFzbJ/vrF+WBuARH1lX?=
 =?iso-8859-1?Q?zjDHXBMsE/rGv4BQECzv/ioyKIg60R5hefkasIEdwajyfbb5mMcf2RxO3i?=
 =?iso-8859-1?Q?3P2SMuNC9L64FhZoVTSJirU1o0DZqa/6CvQV33K/CPDpjN402QhJMlPK6e?=
 =?iso-8859-1?Q?fgglXIWTHfz0T7eRxvztLfD7K14vMdvtbjXcCgrFIMlMHyzqoLmMDGjS/+?=
 =?iso-8859-1?Q?Y69JJll/1LyjASBVlAPU+dM5lGcxrnYuxPM2DwF2D+pJeIJ4n5mgqAZdPR?=
 =?iso-8859-1?Q?1jswLFrlw2/Ar7cP0VxvbGBWhGVoUMmsnRqfM7xF0WnMKAom/bu6aV/eGj?=
 =?iso-8859-1?Q?tgRW+hpCUi/mhc23/S3yNjChyZBjabJ520fvj1Tmg5IZ0FnAB6hO9PXnaf?=
 =?iso-8859-1?Q?rDLZPomu4jLeJuQ5iErlfTGoxW3IiDSc2XogyeLhJpyj5AFRdbHIwCl84C?=
 =?iso-8859-1?Q?afqXiMR2LBJ02tWUEzJzaGtPHF6UE7zsjPB8ak0qt38uKH/5sAgVFzhaI8?=
 =?iso-8859-1?Q?Tzz4lI0DSmvMMpG13pUQoD5r/qwf9KY+eqUneSzqj0lct895ZYxhbYKduW?=
 =?iso-8859-1?Q?Dkiebex1Zda+kGDa6C/SrU4J9FcZiHwSK0cU895PEAAxg7AX8hbZTk7i7o?=
 =?iso-8859-1?Q?YitqD1yBQz4VrAWv/QYcMzHxSAlF7zEok+ZuXPqLgnwV68ge+5NIwaF4xL?=
 =?iso-8859-1?Q?FMbd57z0JQ=3D=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: smartandconnective.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 4289dd11-136b-46d3-7712-08df669994d2
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 17:23:12.2482 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7f3dead9-eeef-44dc-ad5d-e14fabd26082
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yHV5PIhaHS1TcBrJsKcSx2TnHgub7vGS6lBHt46shhznStA0TfiYRyPkpAuCfmj7+ucs5vaxGeM8ivFufVWggk7bQcL0ASTRZ+OlNW1/yY0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MR1PPF30E4313DB
Subject: [Buildroot] [PATCH v2] package/pkg-cargo: pass host tools and flags
 to Cargo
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sebastien Laveze <slaveze@smartandconnective.com>

When cross-compiling, Cargo builds the dependencies of build scripts
for the host. If HOST_CC is unset, cc-rs can fall back to CC, which
Buildroot sets to the target compiler.

This typically happens for crates with build.rs having C libraries dependencies.

For example, xh 0.26.3 uses syntect in build.rs to generate syntax
highlighting assets. Through onig, syntect pulls in onig_sys 69.9.3
for both the host and the target. When building xh for ARMv7 on
x86_64, the host build of onig_sys passes -m64 to the ARM compiler
while compiling Oniguruma.

  arm-buildroot-linux-gnueabihf-gcc.br_real: error: unrecognized command-line option '-m64'

Pass the host tools, C and C++ flags and pkg-config settings through
HOST_* variables in PKG_CARGO_ENV. This lets cc-rs use the native
compiler for host dependencies and the cross-compiler for the target.

https://docs.rs/cc/1.2.55/cc/#external-configuration-via-environment-variables
Signed-off-by: Sebastien Laveze <slaveze@smartandconnective.com>
---
 package/pkg-cargo.mk | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/package/pkg-cargo.mk b/package/pkg-cargo.mk
index 08ad800363..787d5e5ea3 100644
--- a/package/pkg-cargo.mk
+++ b/package/pkg-cargo.mk
@@ -52,7 +52,21 @@ PKG_CARGO_ENV = \
 	CARGO_TARGET_APPLIES_TO_HOST="false" \
 	CARGO_BUILD_TARGET="$(RUSTC_TARGET_NAME)" \
 	CARGO_HOST_RUSTFLAGS="$(addprefix -C link-args=,$(HOST_LDFLAGS))" \
-	CARGO_TARGET_$(call UPPERCASE,$(RUSTC_TARGET_NAME))_LINKER=$(notdir $(TARGET_CROSS))gcc
+	CARGO_TARGET_$(call UPPERCASE,$(RUSTC_TARGET_NAME))_LINKER=$(notdir $(TARGET_CROSS))gcc \
+	HOST_AR="$(HOSTAR)" \
+	HOST_AS="$(HOSTAS)" \
+	HOST_CC="$(HOSTCC)" \
+	HOST_CXX="$(HOSTCXX)" \
+	HOST_CPP="$(HOSTCPP)" \
+	HOST_LD="$(HOSTLD)" \
+	HOST_NM="$(HOSTNM)" \
+	HOST_RANLIB="$(HOSTRANLIB)" \
+	HOST_CFLAGS="$(HOST_CFLAGS)" \
+	HOST_CXXFLAGS="$(HOST_CXXFLAGS)" \
+	HOST_PKG_CONFIG_SYSROOT_DIR="/" \
+	HOST_PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 \
+	HOST_PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 \
+	HOST_PKG_CONFIG_LIBDIR="$(HOST_DIR)/lib/pkgconfig:$(HOST_DIR)/share/pkgconfig"
 
 # We always set both CARGO_PROFILE_DEV and CARGO_PROFILE_RELEASE
 # as we are unable to select a build profile using the environment.
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
