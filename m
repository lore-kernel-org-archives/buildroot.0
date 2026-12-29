Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E0F606A683
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 09:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MAGZO5eR;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=orange.com header.i=@orange.com header.a=rsa-sha256 header.s=orange002 header.b=smUs0Hp3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5CFF6806D0;
	Tue, 29 Dec 2026 09:16:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Y3tn4nld3RQ; Tue, 29 Dec 2026 09:16:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 71ED1808D3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798535775;
	b=FHjB7u9jAmueYOCqP5TNloNfE2Y/REiqnSnBmjZ0LQPvlUJTtsTCoGMhqCGudRcsM80+
	 yQzSJyDZvAfenXcXS13i/A49cjG4xTVo15en0ChaYB+uTvTFgJafb0R5Vqrh8IfETzDFW
	 /00+SZdEvtmfpl895OIJG6+gDmupxbHudo+eGgzHw7KhZTSB6+3vNmWxs3W3XLcG+LO/C
	 du6qvOMBb66uq79sQpwDcPV4L89tQTEXTm8Jwk5iW5gC9u92QZdaiYggqBJKFSSNwAdTR
	 nHgNK+4cjSk6WPd6VvOlLAVUsD0mA1Pp+/ontLwxSbumkNZ1g8IYk2RGsQYZ3UUp8Mg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798535775;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:Received:
	 Received:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 From:To:CC:Date:Message-ID:X-Mailer:MIME-Version:X-Patchwork-Hint:
	 X-Originating-IP:X-ClientProxiedBy:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=2Vl6BildavXMiKbQACllKMb0TEKs7tZ4sWEY58B2bCA=;
	b=ouna9PFPuas1Sl1YMbtknRGIz5R9YFI9elLYNF+ko49Kd5U2MT4n2Q7pUVFc9o6G9eS2
	 m+SfVsN22LBwvC3tGWuHpCg+ARQHsPb9MjPxgKjTDLM3yCH4ixPfjHh5pfoSt9QalgKbb
	 mqhcLtVb9uLdQj85fretZqpnga3u6LvjxGZW+sNmPcj7jQ89w9PLhgFwG0F1bEWSMa4LA
	 ZsbyX21O9IHtPyhTqmbGGuAMQhIdzd6uM2ecJGyDXtQB6p+Vxl4sbeJli+BPeVz8YDBi8
	 PhyoS4JmVTljvYv7SJvF3KVleK8ekSYQ5yJsBTyBJXWqO83Ow6gNAr1Mbxyyw389jpw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798535775;
	bh=2Vl6BildavXMiKbQACllKMb0TEKs7tZ4sWEY58B2bCA=;
	h=From:To:CC:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=MAGZO5eRS9SBsIafxRvwrUcm7gFow5TU4xpDeY3KN1dPPS/ObJDG6/pCfyQPX8wIE
	 //t/SgVUJTo5UuGK8Xn3sCt1AH5hZ9R9yXqgoaN55rAeFVDkcrBdct/lkJcQWsrXdR
	 YXpKihHUkjbnE9mWOat4xLpGkuRukFbUJ+C+Hxtx3VYk+gGcRxsmAnUUhH2Z7vNFoq
	 lwuXD2uEvTYFkcmfg720gDgHEz/v5LIdF4NU19+vJqLCawc1UEbApT1vB5Swp7CTPh
	 h+hebpKvkc93JBF8yP3lVKV0ZnMQndHtvuQuhTuvD+X6Z8h54Yak/++42EbGghDxoQ
	 nCJPUIRaiRtFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 71ED1808D3;
	Tue, 29 Dec 2026 09:16:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4EB7849E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:16:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3C34E4008C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:16:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UjQtdYnUDWY1 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 09:16:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C8EC040087
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.12.126.236
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.12.126.236;
 helo=smtp-out.orange.com; envelope-from=yann.morin@orange.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=orange.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=orange.com header.i=@orange.com header.a=rsa-sha256
 header.s=orange002 header.b=smUs0Hp3
Received: from smtp-out.orange.com (smtp-out.orange.com [80.12.126.236])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C8EC040087
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=orange.com; i=@orange.com; q=dns/txt; s=orange002;
 t=1798535773; x=1830071773;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=SKinnk0cMJTusxGb8ZEsz9tYdVRYan3ycZtyN+hEwuw=;
 b=smUs0Hp3kOqIM5IXzF6wXYWppQTZhKBy7wtzQaTJJzWgNin/h/zi4khG
 YOy7IrJIecJl/tHoBPg64DVgZBc+p+DkLM0qyKIlcaicCcJF9uRUYlExx
 /lqOU5WR9XLXIaaerKJrvdgWfHGNm015Uic/uPUB6Ql286ULLJeGFH+4H
 D1HTJqR8CBrgtGJI770sccj8H6MDbsVotukIccfX6ZSph8uBs3f4/hVtU
 +UEMKFo36ivD29wK2FWYHYqxC8FVWfLyAkoK7TLYC5bU8MCNlYRyuQR57
 0zxMVumRgoLl3gdDPnNQMvblyn9mMarv2xdxlGBtDzca7mUAP2vE7Da34 w==;
X-CSE-ConnectionGUID: ymy2APUaS5WgiWuEt4N+Sg==
X-CSE-MsgGUID: KfOvkp7YTNu0By0U/1essQ==
Received: from unknown (HELO opfedv1rlp0c.nor.fr.ftgroup) ([x.x.x.x]) by
 smtp-out.orange.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 29 Dec 2026 10:16:09 +0100
Received: from unknown (HELO OPE16NORMBX506.corporate.adroot.infra.ftgroup)
 ([x.x.x.x]) by opfedv1rlp0c.nor.fr.ftgroup with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 10:16:09 +0100
Received: from yd-6wlzhs3 [x.x.x.x] by
 OPE16NORMBX506.corporate.adroot.infra.ftgroup
 [x.x.x.x] with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58;
 Tue, 29 Dec 2026 10:16:07 +0100
Received: by yd-6wlzhs3 (sSMTP sendmail emulation);
 Tue, 29 Dec 2026 10:16:07 +0100
X-CSE-ConnectionGUID: LazvgfxdSjazGM862gqELQ==
X-CSE-MsgGUID: zCcxX6K2S5OK1nvdoIITmg==
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; d="scan'208";a="520843114"
From: <yann.morin@orange.com>
To: <buildroot@buildroot.org>
CC: "Yann E . MORIN" <yann.morin@orange.com>
Date: Tue, 29 Dec 2026 10:16:07 +0100
Message-ID: <cover.1798535763.git.yann.morin@orange.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Patchwork-Hint: ignore
X-ClientProxiedBy: OPE16NORMBX508.corporate.adroot.infra.ftgroup
 (10.115.27.28) To OPE16NORMBX506.corporate.adroot.infra.ftgroup
 (10.115.27.26)
Subject: [Buildroot] [PATCH 0/2] package: two security bumps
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogIllhbm4gRS4gTU9SSU4iIDx5YW5uLm1vcmluQG9yYW5nZS5jb20+CgpIZWxsbyBBbGwh
CgpUaGlzIHNtYWxsIHNlcmllcyBidW1wcyB0d28gZG9ja2VyLXJlbGF0ZWQgcGFja2FnZXMgd2l0
aCBzZWN1cml0eSBmaXhlcy4KCgpSZWdhcmRzLApZYW5uIEUuIE1PUklOLgoKClRoZSBmb2xsb3dp
bmcgY2hhbmdlcyBzaW5jZSBjb21taXQgOGFhMDE1NjdjMzZhYjQ5YzMyZWE4NzliYmIxY2U0NDli
OTk4ODJiMAoKICBwYWNrYWdlL3J0bDg3MjNidTogYnVtcCB0byB2ZXJzaW9uIDIwMjYtMTItMjgg
KDIwMjYtMTItMjggMTc6MjI6MDEgKzAxMDApCgoKYXJlIGF2YWlsYWJsZSBhcyBwYXRjaGVzIGlu
IHRoaXMgbWFpbCBzZXJpZXMsCgpmb3IgeW91IHRvIGFwcGx5IHBhdGNoZXMgdXAgdG8gNGYzYWFm
M2MxYzcwNDgxNjU1MGY2MjZiZGUxMTcxYTEyNWIzYjA1MgoKICBwYWNrYWdlL2RvY2tlci1jcmVk
ZW50aWFsLWdjcjogc2VjdXJpdHkgYnVtcCB0byAyLjIuNCAoMjAyNi0xMi0yOSAxMDoxMzozMSAr
MDEwMCkKCgotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tCllhbm4gRS4gTU9SSU4gKDIpOgogICAgICBwYWNrYWdlL2Rpc3RyaWJ1
dGlvbi1yZWdpc3RyeTogc2VjdXJpdHkgYnVtcCB0byB2ZXJzaW9uIDMuMS41CiAgICAgIHBhY2th
Z2UvZG9ja2VyLWNyZWRlbnRpYWwtZ2NyOiBzZWN1cml0eSBidW1wIHRvIDIuMi40CgogcGFja2Fn
ZS9kaXN0cmlidXRpb24tcmVnaXN0cnkvZGlzdHJpYnV0aW9uLXJlZ2lzdHJ5Lmhhc2ggfCAyICst
CiBwYWNrYWdlL2Rpc3RyaWJ1dGlvbi1yZWdpc3RyeS9kaXN0cmlidXRpb24tcmVnaXN0cnkubWsg
ICB8IDIgKy0KIHBhY2thZ2UvZG9ja2VyLWNyZWRlbnRpYWwtZ2NyL2RvY2tlci1jcmVkZW50aWFs
LWdjci5oYXNoIHwgMiArLQogcGFja2FnZS9kb2NrZXItY3JlZGVudGlhbC1nY3IvZG9ja2VyLWNy
ZWRlbnRpYWwtZ2NyLm1rICAgfCAyICstCiA0IGZpbGVzIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygr
KSwgNCBkZWxldGlvbnMoLSkKCi0tCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIOKVreKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKVrgrila3ilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilKzilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilKQg
ICAgICAgXyAgIPCfjJXilJzilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDila4K4pSCICBZYW5uIEUuIE1PUklOICDilIIgUmVhbC1UaW1lIEVtYmVk
ZGVkIOKUgiAgICBfXy8gKSAgICDilIIgLyJcIEFTQ0lJIFJJQkJPTiDilIIK4pSCICAgICAgICAg
ICAgICAgICDilIIgU29mdHdhcmUgIERlc2lnbmVyIOKUgiAgXy8gLSAvJyAgICDilIIgXCAvIENB
TVBBSUdOICAgICDilIIK4pSCICszMyA2MzguNDExLjI0NSDilbDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilKQgKF8gICAgYC0tLCAg
4pSCICBYICBBR0FJTlNUICAgICAg4pSCCuKUgiB5YW5uLm1vcmluIChhdCkgb3JhbmdlLmNvbSAg
ICAgICAgICAg4pSCXz0iICAgICwtLScgIOKUgiAvIFwgSFRNTCBNQUlMICAgIOKUggrilbDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilKQg
ICAgICAvICAgICAg4pSc4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pWvCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIOKV
sOKUgOKUgOKUgOKUgOKUgOKUtOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKVrwpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18NCkNlIG1lc3NhZ2UgZXQgc2Vz
IHBpZWNlcyBqb2ludGVzIHBldXZlbnQgY29udGVuaXIgZGVzIGluZm9ybWF0aW9ucyBjb25maWRl
bnRpZWxsZXMgb3UgcHJpdmlsZWdpZWVzIGV0IG5lIGRvaXZlbnQgZG9uYw0KcGFzIGV0cmUgZGlm
ZnVzZXMsIGV4cGxvaXRlcyBvdSBjb3BpZXMgc2FucyBhdXRvcmlzYXRpb24uIFNpIHZvdXMgYXZl
eiByZWN1IGNlIG1lc3NhZ2UgcGFyIGVycmV1ciwgdmV1aWxsZXogbGUgc2lnbmFsZXINCmEgbCdl
eHBlZGl0ZXVyIGV0IGxlIGRldHJ1aXJlIGFpbnNpIHF1ZSBsZXMgcGllY2VzIGpvaW50ZXMuIExl
cyBtZXNzYWdlcyBlbGVjdHJvbmlxdWVzIGV0YW50IHN1c2NlcHRpYmxlcyBkJ2FsdGVyYXRpb24s
DQpPcmFuZ2UgZGVjbGluZSB0b3V0ZSByZXNwb25zYWJpbGl0ZSBzaSBjZSBtZXNzYWdlIGEgZXRl
IGFsdGVyZSwgZGVmb3JtZSBvdSBmYWxzaWZpZS4gTWVyY2kuDQoNClRoaXMgbWVzc2FnZSBhbmQg
aXRzIGF0dGFjaG1lbnRzIG1heSBjb250YWluIGNvbmZpZGVudGlhbCBvciBwcml2aWxlZ2VkIGlu
Zm9ybWF0aW9uIHRoYXQgbWF5IGJlIHByb3RlY3RlZCBieSBsYXc7DQp0aGV5IHNob3VsZCBub3Qg
YmUgZGlzdHJpYnV0ZWQsIHVzZWQgb3IgY29waWVkIHdpdGhvdXQgYXV0aG9yaXNhdGlvbi4NCklm
IHlvdSBoYXZlIHJlY2VpdmVkIHRoaXMgZW1haWwgaW4gZXJyb3IsIHBsZWFzZSBub3RpZnkgdGhl
IHNlbmRlciBhbmQgZGVsZXRlIHRoaXMgbWVzc2FnZSBhbmQgaXRzIGF0dGFjaG1lbnRzLg0KQXMg
ZW1haWxzIG1heSBiZSBhbHRlcmVkLCBPcmFuZ2UgaXMgbm90IGxpYWJsZSBmb3IgbWVzc2FnZXMg
dGhhdCBoYXZlIGJlZW4gbW9kaWZpZWQsIGNoYW5nZWQgb3IgZmFsc2lmaWVkLg0KVGhhbmsgeW91
LgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJv
b3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVp
bGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
