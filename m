Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B25C606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 11:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Vz/bS1Ea;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=orange.com header.i=@orange.com header.a=rsa-sha256 header.s=orange002 header.b=d/WwK+nH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0067E6071E;
	Mon, 30 Nov 2026 11:55:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mdjCJ-XW0uTH; Mon, 30 Nov 2026 11:55:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C0E7660738
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796039736;
	b=b+VyPNiw+zqNvn7YfKY7IAjZjXxKa7Nms/dj7jpVgAf9oh8zKdDJCdA4HxT8GQYfF914
	 AYptMDsCyG1ewKfumyJ1bBKl51oOSjY8Ahqnpz568Ys+nbAF230cdbekhTmvp18sS6wGJ
	 8ymxcetU5Elt4y2oVQGHfLjIY0NvVt/zn7XXNpSwgJacKukB+T0mzRSC2aCWnUWSEo8rB
	 TzrVUaK3yZdIUYetQ8S2zD/YLuzJqMIUMpS8r7MnuR+zGp9eZngBZ9ERn2LI2hnLbTK48
	 FAwoMkXa4GjwDQc8S4IYl+iraRtH+dSk8YZCg65MJyiQm2DnG79IeEbFPzg3CHBvfhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796039736;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:Received:
	 Received:Received:From:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Date:To:CC:Message-ID:References:
	 MIME-Version:Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-ClientProxiedBy:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Crs2Djdu6ri5S14lrTH1TdrAcHOgpPe9Khvb7cAcdMM=;
	b=oKwjTCsoXrE/s02zESn2Mkj+AyFAq1ToUpx45U4aTwngDG6WWiWMJ5BYgwRkZZkb3tHc
	 Ps6oqrjfXdoTXlPauGYL7VQ5bBtCw+XQLNMu6t6/sCjFZpDyjpUiwC3oU5QL+9wFlOYao
	 d5/CzhPU6ED5S0q0qyYTccoC20yuHAKOuQIFqa4bGzJdBFRy4grhfwvu6NZu8PQHM7+Lh
	 XG1jaY49PEtjlyFWArLKnfPpGqrRb3x3UxZ/q5EJICzenOTA7/40E7RmEDBKCnA1OKHeE
	 D5NeqLeXJMQXlnWqZTQHjn3POzowx5CLlrvy9zMy29KpEwfZxTCCtzE4pOb224TiuFg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796039736;
	bh=Crs2Djdu6ri5S14lrTH1TdrAcHOgpPe9Khvb7cAcdMM=;
	h=From:Date:To:CC:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Vz/bS1EaXHQg3Hw/6/831JCBOT0VKt/cGCt1Y3S7L+XJ9+cYxHs33xs4USv82YFH/
	 saRu8aSpCyVkZnclIijyUP4+4J/RiW0cIHOyvpKIZApt5mxq2ONJtzYI7lPKo0DSTo
	 8MYsYqpDcPYJtwe+XnSYPeUpU4rzyNbm6MTQADZNspVTAEaiTpLyr0VjiN/wg8MvB/
	 nKQWwKQAAlTqHInFwQ+jPC7jbwjjyqPLC2mmSP+iyZRfUMiswbmik8PLx3OufnsUbu
	 tgOjd4IychmryD0X9oX1QEE2GmY+j1+ENsIucKX1qxShNgNIqtrit5e6VL6pV1gGW4
	 LM63ur2fx7/fQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C0E7660738;
	Mon, 30 Nov 2026 11:55:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4DC0AB6A
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 11:55:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3F66080DE8
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 11:55:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ruOw-Eh_vBNs for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 11:55:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0027B80D85
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=80.12.126.236
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.12.126.236;
 helo=smtp-out.orange.com; envelope-from=yann.morin@orange.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=orange.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=orange.com header.i=@orange.com header.a=rsa-sha256
 header.s=orange002 header.b=d/WwK+nH
Received: from smtp-out.orange.com (smtp-out.orange.com [80.12.126.236])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0027B80D85
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 11:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=orange.com; i=@orange.com; q=dns/txt; s=orange002;
 t=1796039733; x=1827575733;
 h=date:to:cc:subject:message-id:references:mime-version:
 in-reply-to:content-transfer-encoding:from;
 bh=GD3jjR5LImrl7SKXfwkDIrgbLkpqPtSiZxTUTGyKLFY=;
 b=d/WwK+nHJsDWZpm70RAXArl5T1Gp/GamEfvdYYWScDI0L0SAmkWUGqY3
 BarUh5YcX1Fe8QRbCQH33vSyd1HzZIlyFE84YVxdfMOHOK/VsgtxqsxH7
 +Rs87ChBuftj3GCqzm4gkDk/22jNVgSiqXaOcX9i0AMohwpESLxwM92Nq
 PPJAJlTqTDrrvKo5SdHJyonnZp6/GT/CIr+4a8qY/WlQ8neIGTFMN3Ye3
 SO8s+wXyFICFGDuc6YnT0z4Usr6c5F5X1TlUW9s9ssgvD3DKpi3UmUI3c
 Fj8GXmY50Tn6eHhH0Aw882AcdAUT0aFm5W4Hc9rBWq7sxAMg1z4vrsbhZ Q==;
X-CSE-ConnectionGUID: IeJNfpBRRkaUnO5xrUTWpQ==
X-CSE-MsgGUID: KcbQUtjUQKeMjcrT1qNM/w==
Received: from unknown (HELO opfedv3rlp0b.nor.fr.ftgroup) ([x.x.x.x]) by
 smtp-out.orange.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 30 Nov 2026 12:55:29 +0100
Received: from unknown (HELO OPE16NORMBX502.corporate.adroot.infra.ftgroup)
 ([x.x.x.x]) by opfedv3rlp0b.nor.fr.ftgroup with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 12:55:29 +0100
Received: from yd-6wlzhs3 [x.x.x.x] by
 OPE16NORMBX502.corporate.adroot.infra.ftgroup
 [x.x.x.x] with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57;
 Mon, 30 Nov 2026 12:55:28 +0100
Received: by yd-6wlzhs3 (sSMTP sendmail emulation);
 Mon, 30 Nov 2026 12:55:27 +0100
From: yann.morin@orange.com
X-CSE-ConnectionGUID: WiZ9/WDVSFSaxEDf6EqJ/g==
X-CSE-MsgGUID: Lq046FU7Q2GzmzhYl9Tmlw==
X-IronPort-AV: E=Sophos;i="6.27,242,1787004000"; d="scan'208";a="500404679"
X-Amp-Result: SKIPPED(no attachment in message)
Date: Mon, 30 Nov 2026 12:55:27 +0100
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
CC: <buildroot@buildroot.org>
Message-ID: <aw1j9XgbtiDXQCzu@yd-6wlzhs3>
References: <6b0cfcd4.b1a1f242.237ced.c37e@mx.google.com>
 <aw0xMWekw_sYMnvQ@yd-6wlzhs3> <aw1H64sGmkrOauV3@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <aw1H64sGmkrOauV3@windsurf>
X-ClientProxiedBy: OPE16NORMBX503.corporate.adroot.infra.ftgroup
 (10.115.26.27) To OPE16NORMBX502.corporate.adroot.infra.ftgroup
 (10.115.26.26)
Subject: Re: [Buildroot] [autobuild.buildroot.org] Your daily results for
 2026-11-29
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhvbWFzLCBBbGwsCgpPbiAyMDI2LTExLTMwIDEwOjU2ICswMTAwLCBUaG9tYXMgUGV0YXp6b25p
IHNwYWtlIHRodXNseToKPiBPbiBNb24sIE5vdiAzMCwgMjAyNiBhdCAwOToxNzo1M0FNICswMTAw
LCB5YW5uLm1vcmluQG9yYW5nZS5jb20gd3JvdGU6Cj4gPiBPbiAyMDI2LTExLTMwIDA0OjM0IC0w
MDAwLCBCdWlsZHJvb3QgTm90aWZpY2F0aW9ucyBzcGFrZSB0aHVzbHk6Cj4gPiA+IE91dGRhdGVk
IHBhY2thZ2VzClstLVNOSVAtLV0KPiA+IFdlaXJkLi4gRXhjZXB0IGZvciBncHNkLCBhbGwgYXJl
IGFscmVhZHkgdXBkYXRlZCBpbiB0aGUgbWFzdGVyIGJyYW5jaAo+ID4gc2luY2UgbGFzdCBtb25k
YXkuLi4KPiBXaGVuIHRoZXJlIGlzIGEgIm5leHQiIGJyYW5jaCBvcGVuZWQsIHdoaWNoIGlzIHRo
ZSBjYXNlIGN1cnJlbnRseSwKPiB0aGVuIHRoZSBjb21wYXJpc29uIGlzIGRvbmUgYmV0d2VlbiAi
bmV4dCIgYW5kIHJlbGVhc2UtbW9uaXRvcmluZy5vcmcKPiAoYXMgbmV4dCBpcyB1c3VhbGx5IGV4
cGVjdGVkIHRvIGhhdmUgdGhlIGxhdGVzdCB2ZXJzaW9uKS4gQnV0IGlmIHRob3NlCj4gYnVtcHMg
d2VyZSBzZWN1cml0eSBidW1wcyB0aGF0IGxhbmRlZCBidXQgYXJlIG5vdCBpbiBuZXh0LCB0aGVu
IGl0J3MKPiAibm9ybWFsIiB0aGF0IHlvdSBzZWUgdGhpcyBkaXNjcmVwYW5jeS4KClRoYW5rcyBm
b3IgdGhlIGZlZWRiYWNrLgoKSSB3b3VsZCBhcmd1ZSB0aGF0IHRoaXMgZGlzY3JlcGFuY3kgaXMg
bm90IG5vcm1hbDogaWYgdGhlIHBhY2thZ2UgaXMgdXAKdG8gZGF0ZSBvbiBtYXN0ZXIsIHRoZW4g
aXQgaXMgbm90IG91dGRhdGVkLCBldmVuIHdoZW4gbmV4dCBpcyBvcGVuLgpJbmRlZWQsIHdoZW4g
bmV4dCBpcyBldmVudHVhbGx5IG1lcmdlZCBiYWNrIGludG8gbWFpbiwgdGhlIHBhY2thZ2Ugd2ls
bApiZSB1cCB0byBkYXRlIGJ5IHRoZSB2ZXJ5IHZpcnR1ZSBvZiBhbHJlYWR5IGJlaW5nIHVwIHRv
IGRhdGUgb24gbWFzdGVyLgoKQXMgeW91IHNhaWQsIGZvciBzZWN1cml0eSByZWFzb25zLCBhIHBh
Y2thZ2UgbWF5IHZlcnkgd2VsbCBiZSB1cGRhdGVkIG9uCm1hc3RlciBhbmQgbm90IGluIG5leHQs
IHNvIGdldHRpbmcgYSByZXBvcnQgdGhhdCB0aGUgcGFja2FnZSBpcyBvdXRkYXRlZAooYW5kIHRo
dXMgdnVsbmVyYWJsZSkgd2hlbiB0aGUgc2VjdXJpdHkgYnVtcCBpcyBwcmVzZW50IG9uIG1hc3Rl
ciwgaXMKanVzdCBhZGRpbmcgYSBiaXQgbW9yZSBub2lzZSB0byB0aGUgd2Vla2x5IHJlcG9ydC4K
ClNvLCBJTUhPLCBkdXJpbmcgdGhlIHJjLXBoYXNlLCBhIHBhY2thZ2Ugc2hvdWxkIG9ubHkgYmUg
cmVwb3J0ZWQgYXMKYmVpbmcgb3V0ZGF0ZWQsIHdoZW4gaXQgaXMgb3V0ZGF0ZWQgb24gYm90aCBt
YXN0ZXIgX2FuZF8gbmV4dC4KClJlZ2FyZHMsCllhbm4gRS4gTU9SSU4uCgotLSAKICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg4pWt4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pWuCuKVreKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUrOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUpCAgICAgICBfICAg8J+MleKUnOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKVrgrilIIgIFlhbm4gRS4g
TU9SSU4gIOKUgiBSZWFsLVRpbWUgRW1iZWRkZWQg4pSCICAgIF9fLyApICAgIOKUgiAvIlwgQVND
SUkgUklCQk9OIOKUggrilIIgICAgICAgICAgICAgICAgIOKUgiBTb2Z0d2FyZSAgRGVzaWduZXIg
4pSCICBfLyAtIC8nICAgIOKUgiBcIC8gQ0FNUEFJR04gICAgIOKUggrilIIgKzMzIDYzOC40MTEu
MjQ1IOKVsOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUpCAoXyAgICBgLS0sICDilIIgIFggIEFHQUlOU1QgICAgICDilIIK4pSCIHlh
bm4ubW9yaW4gKGF0KSBvcmFuZ2UuY29tICAgICAgICAgICDilIJfPSIgICAgLC0tJyAg4pSCIC8g
XCBIVE1MIE1BSUwgICAg4pSCCuKVsOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUpCAgICAgIC8gICAgICDilJzilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDila8KICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAg4pWw4pSA4pSA4pSA4pSA4pSA4pS04pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pWvCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXw0KQ2UgbWVzc2FnZSBldCBzZXMgcGllY2VzIGpvaW50ZXMgcGV1dmVudCBjb250ZW5p
ciBkZXMgaW5mb3JtYXRpb25zIGNvbmZpZGVudGllbGxlcyBvdSBwcml2aWxlZ2llZXMgZXQgbmUg
ZG9pdmVudCBkb25jDQpwYXMgZXRyZSBkaWZmdXNlcywgZXhwbG9pdGVzIG91IGNvcGllcyBzYW5z
IGF1dG9yaXNhdGlvbi4gU2kgdm91cyBhdmV6IHJlY3UgY2UgbWVzc2FnZSBwYXIgZXJyZXVyLCB2
ZXVpbGxleiBsZSBzaWduYWxlcg0KYSBsJ2V4cGVkaXRldXIgZXQgbGUgZGV0cnVpcmUgYWluc2kg
cXVlIGxlcyBwaWVjZXMgam9pbnRlcy4gTGVzIG1lc3NhZ2VzIGVsZWN0cm9uaXF1ZXMgZXRhbnQg
c3VzY2VwdGlibGVzIGQnYWx0ZXJhdGlvbiwNCk9yYW5nZSBkZWNsaW5lIHRvdXRlIHJlc3BvbnNh
YmlsaXRlIHNpIGNlIG1lc3NhZ2UgYSBldGUgYWx0ZXJlLCBkZWZvcm1lIG91IGZhbHNpZmllLiBN
ZXJjaS4NCg0KVGhpcyBtZXNzYWdlIGFuZCBpdHMgYXR0YWNobWVudHMgbWF5IGNvbnRhaW4gY29u
ZmlkZW50aWFsIG9yIHByaXZpbGVnZWQgaW5mb3JtYXRpb24gdGhhdCBtYXkgYmUgcHJvdGVjdGVk
IGJ5IGxhdzsNCnRoZXkgc2hvdWxkIG5vdCBiZSBkaXN0cmlidXRlZCwgdXNlZCBvciBjb3BpZWQg
d2l0aG91dCBhdXRob3Jpc2F0aW9uLg0KSWYgeW91IGhhdmUgcmVjZWl2ZWQgdGhpcyBlbWFpbCBp
biBlcnJvciwgcGxlYXNlIG5vdGlmeSB0aGUgc2VuZGVyIGFuZCBkZWxldGUgdGhpcyBtZXNzYWdl
IGFuZCBpdHMgYXR0YWNobWVudHMuDQpBcyBlbWFpbHMgbWF5IGJlIGFsdGVyZWQsIE9yYW5nZSBp
cyBub3QgbGlhYmxlIGZvciBtZXNzYWdlcyB0aGF0IGhhdmUgYmVlbiBtb2RpZmllZCwgY2hhbmdl
ZCBvciBmYWxzaWZpZWQuDQpUaGFuayB5b3UuCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxk
cm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVp
bGRyb290Cg==
