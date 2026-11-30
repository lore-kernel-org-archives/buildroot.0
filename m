Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA61606A320
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 08:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eyIQNW1J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=orange.com header.i=@orange.com header.a=rsa-sha256 header.s=orange002 header.b=KJ43usLg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C6230405A2;
	Mon, 30 Nov 2026 08:18:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X5istZ2It6sh; Mon, 30 Nov 2026 08:18:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CEF9E4048A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796026682;
	b=CXZyN4tWgbZsryCXfqj7NvPcOQEpzLfuPLmDg6zvEExUup5KyEnagy9UlEs9utziRbda
	 R/274kEqEhPCrC9QwBtxjTNynam8ygi0gnGf1b3MuBdB2JFFk5y30adIbPVvkIDSRyYFQ
	 yBvEusx/eYZanwNzUTofYcK+ryzZh4CWbRXGZ2bFHCor8qv7qS+GTKkrMg2TzvS/iTIBx
	 nt3v87WcOCTK9pfg0jamjaw8RNET57T+TDr1nm43JDpWAMojDdr75av+1AnzfGZHY/1Ij
	 7UKDAndWfsRFM4C1tQve0VrrLrGvHzrd1jqRyjzASQJ8ftmTp/SzwiXnx1Ez/qWsMtw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796026682;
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
	bh=JczX1s70zrsgcNw03dGaLqfnKWjMS0laM8kJycbCzlo=;
	b=TRO5JVr/JvSFhKvD+74y/V8Rw3SYnHlJ8ZPS+32oGh+pVpY9JHFL5CsU/Zqoxiyc3cw8
	 ziTk5F3Qbi3d7fmbrqfn8XvYUGTH4Dzv8OB4L7cCohNM8cSswcHzgJN6FjXApR6n8Q8+s
	 UmLrQp9Fk2FSwZNcjhxW5QI4YUghMenLaYtzi70yWuUjvSwrHVgoFu6rfXCeiaqf8Dxlv
	 U7v/3Pn6e4PwHZo0DOOPSvz71FAOQ2DKHJvh9BvLP5XhOxY20CYmqTCriX+JvUPO/4KeJ
	 kub1tgpfILLHqSFUkRpkBsuoqKKMb2MHoNCzUjI5/XOuqd+lf4zbT0T+9CP7yi4qdug==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796026681;
	bh=JczX1s70zrsgcNw03dGaLqfnKWjMS0laM8kJycbCzlo=;
	h=From:Date:To:CC:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eyIQNW1JisomSKYW4YDPacoSAHCuefl2JyitrqYFOWvO1R1OhKb+aUnQXDrHRnkns
	 CjzO1wshLG0s9oHbu0x7SBX7rxsFXtRF9el8abEezW3n7bkhhwrtB+6hip0phWrAXN
	 VdRgPICkzJI2vNTdSS+FGaksro2bzk/bv8xjMJPL4b97sjDehEieYxUOl6sgyEc8qh
	 C9WH+53tgZTobw6TK5CL3D/jwLfX5in7AB6oUlUeqobQENf1QjRBSv3Ne4KDxIj3t5
	 vCecexESuPpcCILugaGvfPqojgs+a1pSfp/D1hHfv5qh1Byw4PusLfyy0ebnVOBiwr
	 nlkhCXon8u/lw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CEF9E4048A;
	Mon, 30 Nov 2026 08:18:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D691D1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 08:17:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7F386809BD
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 08:17:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fN34CPZUH32x for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 08:17:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1BEE980984
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=80.12.210.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.12.210.122;
 helo=smtp-out.orange.com; envelope-from=yann.morin@orange.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=orange.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=orange.com header.i=@orange.com header.a=rsa-sha256
 header.s=orange002 header.b=KJ43usLg
Received: from smtp-out.orange.com (smtp-out.orange.com [80.12.210.122])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1BEE980984
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 08:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=orange.com; i=@orange.com; q=dns/txt; s=orange002;
 t=1796026678; x=1827562678;
 h=date:to:cc:subject:message-id:references:mime-version:
 in-reply-to:content-transfer-encoding:from;
 bh=M8jGffv0sV67j+LRARycfoPkEr/gDebVyzNBbyxXZuQ=;
 b=KJ43usLgno9LntNcu08Te/W/Bb9OuCgduR4KfQcdKW/iLp5Zl0D7PvJx
 eIfXjopg/yXa0Z0wPlZO/4TsZEmo1CJnYbVBAo3LDVfpxkWRtB2y4I3t9
 2k8agKyp1yQJATzXUtjjgQ/O4MSj1DTBzvmCwKPjPy8tHEKc8mZZipz5m
 cZ2nkdIBVPd4fxAtRIkHLnNm2A6ZjC6HCVEJJvNNTTt228x3mirpql5eM
 G0KuXmw/FWFWkO0FfnhSnnWEOX54Srg8Pe3QpEZt/6ZRqs+oaJpM4pTaE
 PKPc5tEBy7QDTk9l41zDoktKIDiEOpgK1Mf7qUDcQEkkuXFRVnPomiGwg w==;
X-CSE-ConnectionGUID: Vjsl31FoQfO52F6Sa8SxAg==
X-CSE-MsgGUID: LAamNK+3QgCwrcj9nr+biw==
Received: from unknown (HELO opfedv1rlp0g.nor.fr.ftgroup) ([x.x.x.x]) by
 smtp-out.orange.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 30 Nov 2026 09:17:55 +0100
Received: from unknown (HELO OPE16NORMBX506.corporate.adroot.infra.ftgroup)
 ([x.x.x.x]) by opfedv1rlp0g.nor.fr.ftgroup with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:17:54 +0100
Received: from yd-6wlzhs3 [x.x.x.x] by
 OPE16NORMBX506.corporate.adroot.infra.ftgroup
 [x.x.x.x] with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56;
 Mon, 30 Nov 2026 09:17:53 +0100
Received: by yd-6wlzhs3 (sSMTP sendmail emulation);
 Mon, 30 Nov 2026 09:17:53 +0100
From: yann.morin@orange.com
X-CSE-ConnectionGUID: 3WuN8tsgSp+c08gJyuK8pQ==
X-CSE-MsgGUID: u/s2APxcS1+oWxrcUCMY/g==
X-IronPort-AV: E=Sophos;i="6.27,242,1787004000"; d="scan'208";a="505857474"
X-Amp-Result: SKIPPED(no attachment in message)
Date: Mon, 30 Nov 2026 09:17:53 +0100
To: <buildroot@buildroot.org>
CC: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Message-ID: <aw0xMWekw_sYMnvQ@yd-6wlzhs3>
References: <6b0cfcd4.b1a1f242.237ced.c37e@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <6b0cfcd4.b1a1f242.237ced.c37e@mx.google.com>
X-ClientProxiedBy: OPE16NORMBX601.corporate.adroot.infra.ftgroup
 (10.115.26.29) To OPE16NORMBX506.corporate.adroot.infra.ftgroup
 (10.115.27.26)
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi0xMS0zMCAwNDozNCAtMDAwMCwgQnVpbGRyb290IE5vdGlmaWNhdGlvbnMgc3Bha2Ug
dGh1c2x5Ogo+IE91dGRhdGVkIHBhY2thZ2VzCj4gLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLSstLS0tLS0tLS0tKy0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tKy0tLS0tLS0tLS0tLS0tKy0tLS0tLS0tLS0tLS0tCj4gICBhbWF6b24tZWNyLWNyZWRl
bnRpYWwtaGVscGVyIHwgIERJU1RSTyAgfCBodHRwczovL3JlbGVhc2UtbW9uaXRvcmluZy5vcmcv
cHJvamVjdC8zNTk3NjEgfCB2MC4xMi4wICAgICAgfCAwLjEzLjAgICAgICAKPiAgICAgICAgICBk
aXN0cmlidXRpb24tcmVnaXN0cnkgfCAgRElTVFJPICB8IGh0dHBzOi8vcmVsZWFzZS1tb25pdG9y
aW5nLm9yZy9wcm9qZWN0LzM3ODk3NiB8IHYzLjEuMSAgICAgICB8IDMuMS4yICAgICAgIAo+ICAg
ICAgICAgIGRvY2tlci1jcmVkZW50aWFsLWdjciB8ICBESVNUUk8gIHwgaHR0cHM6Ly9yZWxlYXNl
LW1vbml0b3Jpbmcub3JnL3Byb2plY3QvMzc3NDU3IHwgdjIuMi4xICAgICAgIHwgMi4yLjIgICAg
ICAgCj4gICAgICAgICAgICAgICAgICAgICAgICAgICBncHNkIHwgIERJU1RSTyAgfCBodHRwczov
L3JlbGVhc2UtbW9uaXRvcmluZy5vcmcvcHJvamVjdC8wMDY4NDYgfCAzLjI3LjUgICAgICAgfCAz
LjI4ICAgICAgICAKPiAgICAgICAgICAgICAgICAgICAgICBtb3NxdWl0dG8gfCAgRElTVFJPICB8
IGh0dHBzOi8vcmVsZWFzZS1tb25pdG9yaW5nLm9yZy9wcm9qZWN0LzAwNjA3OCB8IDIuMS4yICAg
ICAgICB8IDIuMS40ICAgICAgIAo+ICAgICAgICAgICAgICAgICAgICAgICAgIHNrb3BlbyB8ICBE
SVNUUk8gIHwgaHR0cHM6Ly9yZWxlYXNlLW1vbml0b3Jpbmcub3JnL3Byb2plY3QvMDA5MjE2IHwg
MS4yNC4xICAgICAgIHwgMS4yNS4yICAgICAgCgpXZWlyZC4uIEV4Y2VwdCBmb3IgZ3BzZCwgYWxs
IGFyZSBhbHJlYWR5IHVwZGF0ZWQgaW4gdGhlIG1hc3RlciBicmFuY2gKc2luY2UgbGFzdCBtb25k
YXkuLi4KClJlZ2FyZHMsCllhbm4gRS4gTU9SSU4uCgotLSAKICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAg4pWt4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pWuCuKVreKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUrOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUpCAgICAgICBfICAg8J+MleKUnOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKVrgrilIIgIFlhbm4gRS4gTU9SSU4gIOKUgiBS
ZWFsLVRpbWUgRW1iZWRkZWQg4pSCICAgIF9fLyApICAgIOKUgiAvIlwgQVNDSUkgUklCQk9OIOKU
ggrilIIgICAgICAgICAgICAgICAgIOKUgiBTb2Z0d2FyZSAgRGVzaWduZXIg4pSCICBfLyAtIC8n
ICAgIOKUgiBcIC8gQ0FNUEFJR04gICAgIOKUggrilIIgKzMzIDYzOC40MTEuMjQ1IOKVsOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
pCAoXyAgICBgLS0sICDilIIgIFggIEFHQUlOU1QgICAgICDilIIK4pSCIHlhbm4ubW9yaW4gKGF0
KSBvcmFuZ2UuY29tICAgICAgICAgICDilIJfPSIgICAgLC0tJyAg4pSCIC8gXCBIVE1MIE1BSUwg
ICAg4pSCCuKVsOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUpCAgICAgIC8gICAgICDilJzilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDila8KICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAg4pWw4pSA4pSA4pSA4pSA4pSA4pS04pSA4pSA4pSA4pSA4pSA4pSA4pSA4pWv
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXw0KQ2Ug
bWVzc2FnZSBldCBzZXMgcGllY2VzIGpvaW50ZXMgcGV1dmVudCBjb250ZW5pciBkZXMgaW5mb3Jt
YXRpb25zIGNvbmZpZGVudGllbGxlcyBvdSBwcml2aWxlZ2llZXMgZXQgbmUgZG9pdmVudCBkb25j
DQpwYXMgZXRyZSBkaWZmdXNlcywgZXhwbG9pdGVzIG91IGNvcGllcyBzYW5zIGF1dG9yaXNhdGlv
bi4gU2kgdm91cyBhdmV6IHJlY3UgY2UgbWVzc2FnZSBwYXIgZXJyZXVyLCB2ZXVpbGxleiBsZSBz
aWduYWxlcg0KYSBsJ2V4cGVkaXRldXIgZXQgbGUgZGV0cnVpcmUgYWluc2kgcXVlIGxlcyBwaWVj
ZXMgam9pbnRlcy4gTGVzIG1lc3NhZ2VzIGVsZWN0cm9uaXF1ZXMgZXRhbnQgc3VzY2VwdGlibGVz
IGQnYWx0ZXJhdGlvbiwNCk9yYW5nZSBkZWNsaW5lIHRvdXRlIHJlc3BvbnNhYmlsaXRlIHNpIGNl
IG1lc3NhZ2UgYSBldGUgYWx0ZXJlLCBkZWZvcm1lIG91IGZhbHNpZmllLiBNZXJjaS4NCg0KVGhp
cyBtZXNzYWdlIGFuZCBpdHMgYXR0YWNobWVudHMgbWF5IGNvbnRhaW4gY29uZmlkZW50aWFsIG9y
IHByaXZpbGVnZWQgaW5mb3JtYXRpb24gdGhhdCBtYXkgYmUgcHJvdGVjdGVkIGJ5IGxhdzsNCnRo
ZXkgc2hvdWxkIG5vdCBiZSBkaXN0cmlidXRlZCwgdXNlZCBvciBjb3BpZWQgd2l0aG91dCBhdXRo
b3Jpc2F0aW9uLg0KSWYgeW91IGhhdmUgcmVjZWl2ZWQgdGhpcyBlbWFpbCBpbiBlcnJvciwgcGxl
YXNlIG5vdGlmeSB0aGUgc2VuZGVyIGFuZCBkZWxldGUgdGhpcyBtZXNzYWdlIGFuZCBpdHMgYXR0
YWNobWVudHMuDQpBcyBlbWFpbHMgbWF5IGJlIGFsdGVyZWQsIE9yYW5nZSBpcyBub3QgbGlhYmxl
IGZvciBtZXNzYWdlcyB0aGF0IGhhdmUgYmVlbiBtb2RpZmllZCwgY2hhbmdlZCBvciBmYWxzaWZp
ZWQuDQpUaGFuayB5b3UuCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0
cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
