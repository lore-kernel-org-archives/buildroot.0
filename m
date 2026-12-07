Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746BD606A685
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 15:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KBnXGoKS;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=smartandconnective.com header.i=@smartandconnective.com header.a=rsa-sha256 header.s=selector1 header.b=c2dhMDbK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4F46D80F78;
	Mon,  7 Dec 2026 15:24:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 03xnJHYcAmRN; Mon,  7 Dec 2026 15:24:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C22C380F2B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796657093;
	b=H9VqoGUJDsgsX6ZTU9WBI1yVWNkopMqViMplUGf/VKBy2Gc+SyWXE1SKsBymwua/1+SP
	 FLr1fNItCf2vqsP6S2psvFmSbczRtogA2rELk2ImkDwotNDv9LEIrfPvz/Ff2wNrkfrYI
	 swnS3s0LWyeFo0QQrJtqIZEqmVKBPo8FgABsFD64Aih+6q9WEJiD6dXHSpDbG/fL2/+Tm
	 KwQADNrZhNHIlfrci1NeRRDgw2X96bCAlmZcqfExdznXLJ6Yc8T4ifqDhCweqD4sgQTcM
	 ETHcmVc5d0/xjM/8/P/XELvlQwJJi9e7x50UFoq4Uz2J32BhccUQ6D313sTFhZ3oLeQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796657093;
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
	bh=zbySIuMGNxrM52+Syt4Ef8uZI40iAhpkF+vnqjyJK9A=;
	b=R0pb2/ypxzWvMlZRQRT8OcEnsJkVYI/5wuYLIOVlUawp6n0BFb9IhF6tD280bOQGOnl6
	 xM6VGCtgrt5emHHjjcW1/M9hGo1n6+N8HMBOPVBaTTCcnJtLNmlh67ClxpxCqNlO6fYaO
	 Vk0o8E3S5S3/rf4p/SITjR1O3QOP3DtUn6r3xmVDrk5hlXTI9IN56UkR+pedtvtquRoTW
	 OjLefqsD8um1i8gppx4r1v93rnmwy9y94+zwl242mUTVNzzS28eD68Q3Uw+WYzy9bNcIG
	 p2VvFzLJU8ffO8IQMjbUV4L58BV8iMIGlkskzceuUI0F7nVoD89YoPbCc69bU3dZu2A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796657093;
	bh=zbySIuMGNxrM52+Syt4Ef8uZI40iAhpkF+vnqjyJK9A=;
	h=From:To:CC:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=KBnXGoKSW33cDy1DINpXD00n1AYcz/5+23ZtwMzyv29R2tzluAB/9VwNPC1SRmZuj
	 SwThAQDhK1DN7PbVmCJLjuTCaTv7Pymwh6n+ljcMdCOn8IbQLfJqH2oCjV45pMU6WH
	 O5TLUGLAyuS6jyFvgE2hlnNFwbzzLpEexgx5dQQcpehYxSjd+FPiK7toEa5LQ4E0qP
	 EtrJH0UOrHR6FAovv9/Wei3Mg61xfMwKcgFjGZvA6V6yN0H7yXJXIZZsF/fSdFYvkc
	 eReDwTp+oyGg+9Y3pDv7N67pBFvph4AYhB5JUgPsw7ntJ52JGF4Owf1djHVhpGlt+J
	 a7HMbSdJptgtw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C22C380F2B;
	Mon,  7 Dec 2026 15:24:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 966CEE0
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 15:24:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 933ED4008B
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 15:24:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IlvYnGy1LPgK for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 15:24:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5438B40085
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::2"
Received-SPF: Pass (sender SPF authorized) identity=helo;
 client-ip=2a01:111:f403:c20a::2;
 helo=paup264cu001.outbound.protection.outlook.com;
 envelope-from=slaveze@smartandconnective.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=smartandconnective.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=smartandconnective.com header.i=@smartandconnective.com
 header.a=rsa-sha256 header.s=selector1 header.b=c2dhMDbK
Received: from PAUP264CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170110002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5438B40085
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 15:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=smartandconnective.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OOUTp+UM7qOSCzi3PbRCbD0C6id514H1wFJLg71Zvsw=;
 b=c2dhMDbKXT/QMR5fZ7M55dGGjvZMv+BTPcokmX2lhjXfE+gWhipWecANJUdO5K7pJw6/CpoR2AVENJO0Ju207vWLTzHdxM4Z9+rY+6NCrWh3CRHqUkzUehLoK+5dYpEha3mobCuYluGBgXvdsJkn4aQD5fxEz9NsR4g53S3wpY9/kKZEZMCEnHF4v+6RadvjKSsJYzsjfvjkj9Kaoj9o+ChDKjRyaUIfRCNRhP3CKU16fkb/zpPiG+dtRQqLUntRlLbx5VxO9D1OsGs78FhdoIafmPBxhCxmmkwPMOFtZDwCNOR7CQZ36N4Gm0MwQPZWkMy7tzealKe6CSwMdugDOQ==
Received: from MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:23::6) by
 PAUP264MB6693.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:530::10) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 15:24:39 +0000
Received: from MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM
 ([fe80::8b80:947d:34dd:b1d1]) by MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM
 ([fe80::8b80:947d:34dd:b1d1%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:24:39 +0000
From: Sebastien LAVEZE <slaveze@smartandconnective.com>
To: "buildroot@buildroot.org" <buildroot@buildroot.org>
CC: Sebastien LAVEZE <slaveze@smartandconnective.com>, James Hilliard
 <james.hilliard1@gmail.com>
Thread-Topic: [PATCH] package/tailscale: bump to version 1.106.4
Thread-Index: AQHdhl8TJnJLjCAuHkSSkFU+4w3gWw==
Date: Mon, 7 Dec 2026 15:24:39 +0000
Message-ID: <20261207152436.988772-1-slaveze@smartandconnective.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=smartandconnective.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MR1P264MB3425:EE_|PAUP264MB6693:EE_
x-ms-office365-filtering-correlation-id: 96b6089d-c0d2-481e-7659-08df547635c2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261009223027099003|261021121427099003|261021135927099003|261021123027099003|3023799007;
x-microsoft-antispam-message-info: EYLVhzIpBUbssmagj4RzVI29M3BfESWt75imd2E03ZD2QQooongZPHD77VB/QntUNp0xdFsuDYVhrvrCDziukFKliN96kNMAslr3j7bPOJiAEL8BQiLc7/p0yEVlXAcXuRSRD1tjGIDS7+cbwKbKMnHO1a35/Xz0AThspaFOjiTzl4QFAGlaN6XokZYNzmjMxg/Q0Ah3OmUV0k6A1Sk9LDwTNHiFT7z3TfSMXBSmjeSHF2/GFR39MsrvAmUV0xVlDypBHp/FHAVCBzKKAXgimfneN2ndS9dkNk98pxj7wfxPYFM6MZEmqkFMAzyelTi5cHE67w83aCerNBczS1TvS04sCuaquj5pW81sXtE1Rumymygbm+SHJ38syxgeFqLYMVw/5AluW4XOQBoBo9J01t/t5Uz+MoEyB1aN277iMYEzDufjQpoNatHVWXlE0dm/AEKKeaWNxqM4JUsLlGk1BPzfXniXTV9SRG2rXAfkujgn3CZ+vIsHrjTx6HpuAWNHs15Mkg0eH80lTX05gsleDYKw3TAt0rh92MKDBYMD9LWmAT7bRSnqkpHRM66WON8PvPw1Qh3w+lokhzdGJa20R/2fnc+GjPCZsi1CraCHCFy+Pzk/rfEGsmPbahWvzgS3s8SRj4ICWMjaxSdekD0NMV5I0RsWjoV6G3JcryH6omg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021135927099003)(261021123027099003)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?g/wHV6hxsK4mJHq31SNr7IyWH/MVbByyKB99sd0o7n8jpynCPImNlZXNR6?=
 =?iso-8859-1?Q?61IlmZdjmBx00VR40Z3eNAuLxHMx1bc7RC3w/2dz5LeQnptCrkvivQbHHg?=
 =?iso-8859-1?Q?kg6O/L0Hh+ap+XPe/9Dke/u9bpT8tomdvMY1+f5OwGOlpKO4V9212LcHlT?=
 =?iso-8859-1?Q?on6n06+k7bQxzMaVcgOQw1DGHfMeQWi5B59fsgq5KdgvceDbgG2DGFMBAt?=
 =?iso-8859-1?Q?UohAUgdmW48otvK/y+cjJMdqvlMwHKDMsRg1UkRJICysS/r8dnfOiuCZGL?=
 =?iso-8859-1?Q?6NBep3Rd4i1RVSKheTaX8O2HXnkKTskw5w+W2dF9pkeiWhdfw2LAgr0ClD?=
 =?iso-8859-1?Q?SwyCoUFwZirpzQ3UHvcD8GbmTk3Nwil9im9f7VWHJFYPrf/rBqUUukX2md?=
 =?iso-8859-1?Q?+vvHkvsubr3kpot8pBMfcUYp7o/0aGeIy59z106pQNcvUD9iDgKXqHvD8o?=
 =?iso-8859-1?Q?+/EUmOsargE2pA8YDWVvJaBQy94uHQT2zBCB54KoHGPsio+/qQfKxp5JBB?=
 =?iso-8859-1?Q?CfmxweR0RlSI69ABMQOfVTJjIrHazIHof9dKFfJu1NynF/OrcXlw7wbdFE?=
 =?iso-8859-1?Q?KfIR8upXQ6IC31ioE9krZu4RP0aRGC2SJf7oTNUOGFPOkAaoFZlfWammtl?=
 =?iso-8859-1?Q?2x/0JawPb+A784Nr9R6dHegI8W6wgQ2bgJAsBBced+W/vv0trYq+ubsACy?=
 =?iso-8859-1?Q?L41BZvSbc8FUyaek7srnTbbfdMuhVnGYy1xH2MSumpenW9bz1DegIjV0Gk?=
 =?iso-8859-1?Q?9e6n0VYRw7NA7hzcgnc1bln49j59TwGMwJXWw9upRLJGMLmWmWQttcQpvl?=
 =?iso-8859-1?Q?d/2T9aEKMgh+yEfk4z/jmHzJDdqpsQez2Q6F9qx4+6ajh/AZ5Mz6vPz0vX?=
 =?iso-8859-1?Q?WxggDYzQaH/i/K0xzWJWufxeA3lNkyg4D6pbEOokClxdcJgwj2oKOeRz4q?=
 =?iso-8859-1?Q?/Y5AyLzOG38/bI/QQa866SolqCjN7TrlimxDJKjkKz0mL5DBgg84NOtHWE?=
 =?iso-8859-1?Q?ix0+XKNRvOny98ECbrU2UKG9JSzvHOGcjCi8ERryE1++RQiwK3Y+6UO7GG?=
 =?iso-8859-1?Q?m4pPM+pZP5h+O1n6eN/vipzU5IqhKNE4zH9FhgXuYK8ulMV0ZvGOrbm1b8?=
 =?iso-8859-1?Q?etrvw6zL0nKas4FEWACPP/S4BlN4dgFC462diu2Q0KsrggbRjIPAH7V6ox?=
 =?iso-8859-1?Q?GAqldXpR5EMlG2shGr33GYtp5niUFDklAfKYOIYodOgTUKbhDLJqOT9fZU?=
 =?iso-8859-1?Q?Bkpi3CBDIK+cnBZSqzzvYuyS1x68WABVsRPWzsKeCGQU4Ik9tI4A0bVFrT?=
 =?iso-8859-1?Q?zvDR/eq/OfzKwlJtllM5fjtdlBgNd6D3PmvhzhDA3miUSbFwHHV2NURuNz?=
 =?iso-8859-1?Q?vaXGSTuh7LDSagD2XgfITxIA0chzPypYckcW4F/ekyEXUjaCeMc9BOoYEb?=
 =?iso-8859-1?Q?6e8cS9fIurdVup2/caaCKcUAzUzdx0loHmE77l+nXhmZDuHAIEgY0H490h?=
 =?iso-8859-1?Q?wB0sCxGjEArETOERTbi9J9KXntOzWAMGJWaPC5yRtFwcRWD1GvD47Tb7VZ?=
 =?iso-8859-1?Q?AeJbVq+kW0z3rvFGPp/VMvTBdSQB91CigjSLH83BdxLUcIiWTP/f7E/YGJ?=
 =?iso-8859-1?Q?bggwQoGeiD0SNGNjX8fzjdyL1TzYn4VpxtJTDgK54KNY7kL8spVVt9ow3g?=
 =?iso-8859-1?Q?T+IGSAfh3Bj1fjb4bbo4DZwxrPR9jxdm2sePesyWOJyyNAmhCAKMp+dlcw?=
 =?iso-8859-1?Q?gfL6x69KwBqYeYg7F7S679VHueNPLaWdkNLsT9vrLFnK8zYfQgIDBbYiRK?=
 =?iso-8859-1?Q?4OgMo/5OVRDBXWC2qSJKv/Mh+wruJDM=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: smartandconnective.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MR1P264MB3425.FRAP264.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 96b6089d-c0d2-481e-7659-08df547635c2
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 15:24:39.4643 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7f3dead9-eeef-44dc-ad5d-e14fabd26082
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jgQq476Z5k+0VMvEcfY2ExKzZxsbKpA9JH6tX0YnwpB5ZS4D9+4XWf3Pddiqjwz/qInBdtvC9QAlAD9lXDgjFKLwOk3QRs/XPnVsnq3RN2g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAUP264MB6693
Subject: [Buildroot] [PATCH] package/tailscale: bump to version 1.106.4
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
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sebastien Laveze <slaveze@smartandconnective.com>

The 1.106 series improves Linux throughput when communicating with
multiple peers and fixes a bug that could leave log uploads stalled
after a network outage [1].

Peers running 1.106 or later use ML-KEM-768 in their WireGuard
handshakes [1]. Version 1.106.4 makes this visible in the verbose
and JSON output of tailscale status [2].

[1] https://tailscale.com/changelog#2026-12-02
[2] https://tailscale.com/changelog#2026-12-03

Signed-off-by: Sebastien Laveze <slaveze@smartandconnective.com>
---
 package/tailscale/tailscale.hash | 2 +-
 package/tailscale/tailscale.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/tailscale/tailscale.hash b/package/tailscale/tailscale.hash
index c75034a872..564dafd7b6 100644
--- a/package/tailscale/tailscale.hash
+++ b/package/tailscale/tailscale.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  6d57857ff91c06ab9b7af465e023c27e27a1caef55e731e7a9f79f144b4bd3cf  tailscale-1.104.2-go2.tar.gz
+sha256  69f4acebf00f904562d990caecd8f1c5d7909f248697d34ebd97b511861a4f95  tailscale-1.106.4-go2.tar.gz
 sha256  a7ca6186a7963a0a60740f6047760eecd7a0234e8c38bd7e1e0bbcb324bda45b  LICENSE
diff --git a/package/tailscale/tailscale.mk b/package/tailscale/tailscale.mk
index b07b3f9631..80112add5d 100644
--- a/package/tailscale/tailscale.mk
+++ b/package/tailscale/tailscale.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-TAILSCALE_VERSION = 1.104.2
+TAILSCALE_VERSION = 1.106.4
 TAILSCALE_SITE = $(call github,tailscale,tailscale,v$(TAILSCALE_VERSION))
 TAILSCALE_LICENSE = BSD-3-Clause
 TAILSCALE_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
