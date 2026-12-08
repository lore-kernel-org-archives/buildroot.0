Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D414D606A32D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 06:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kvAEEMiB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=orange.com header.i=@orange.com header.a=rsa-sha256 header.s=orange002 header.b=TpQaRaAO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9345A406CD;
	Tue,  8 Dec 2026 06:23:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M1AMQ6joi3cf; Tue,  8 Dec 2026 06:23:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 87864405DE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796710997;
	b=fvDvy4w9mval71p5uv7lenOctQDXwa2evDrOQWd48JLo2c0E43dhCoiewk9y2H7sEfCQ
	 iXL/v8DRUHpFA2V/zhJc/bI7uKVMMZvb56QwACaBJ/Drwl/Ac7xOuuZzosWJFQOqBN/H4
	 rTiIkAt4vSvKe72vx+nOtCWjKPmStA/T7QeQojaGGUUnf9gcG+g3AXcHFbJVRZ1mqqQAA
	 UW0WHKg0GSaaTywcWPcrlTn1WF5ewxjW9GqI/8LBlV2BVgon7RQLyoQsAZIQU37qGgr7/
	 bUQHpQ8jD6RrEpIJswaTfAA9HKKgL1WCvKdBdWf7CM2CX66UJPXJ+SPHhTY8JZonI/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796710997;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:Received:
	 Received:Received:From:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Date:To:CC:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Originating-IP:X-ClientProxiedBy:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=c/ZQKm6N2zz/Lf2sN1btWgoGXVEsMMruog/d+mGeU8k=;
	b=s7IBPmn4pWQBU27bBubLRBQ9Tu/eYsEn9ZNHRe5FsH80OutwbUajVV5KQyCMDYCkj0A2
	 IreMyfvjMHrEh2X7pKbQVtm8X7nAMSZQJRafNUvHFAxyUYN1/SIU0up583oIw+04w85AU
	 fb2K+EDTldtt40ue24WekbEP2z0RJlQAl0ehCpLIXcfxshrEhYiqwBi6w3ddJsuBiS04N
	 R6JWlxILOcoDuNSB2ax2/0h05pTvQ1T26pkNkVA2ZSIjE7AJeZr0+/DKTNr3IjGN1yKqv
	 NGlqALyXnJ80NqpxG0ww7ViD7U4UsTInFT19aC7pT92krWxyWj4DZd+aDNwtUsrjXSA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796710997;
	bh=c/ZQKm6N2zz/Lf2sN1btWgoGXVEsMMruog/d+mGeU8k=;
	h=From:Date:To:CC:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kvAEEMiBIE1nW0FI4Vj+/v23f3veNAJCuNM/EidWYlEbqN3Mu0bgnwvyjZWw+rhz8
	 hJHlsuXBz5u0G81PtD8oGgZyySkmGAMy40CYvzDukcOq3oXErI668n6/OmN2GnplxS
	 wHwzZDWxqEYGtSC4D8FXYzBeD2Tw8YqFBLffP64aIsdGHOkLEIpP/x3HYOhxY9XCyI
	 kcR21Uwi0GHMWAyu2kSgkab2eovHG76gtUsNzbKzaxWiyluAm+KZDUzXbJKpTDKKLK
	 FoM1vGWYB9f8p6koEqZiypqjh5d8agHUclSEDL2YTBq0wrqIyk1LmV/JNBXB8HUfyV
	 MI+o1paeOA3YA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 87864405DE;
	Tue,  8 Dec 2026 06:23:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6F78D1C6
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 06:23:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 51D4D6067C
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 06:23:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3XDLAuFMkMBm for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 06:23:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2E36B60639
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=80.12.126.236
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.12.126.236;
 helo=smtp-out.orange.com; envelope-from=yann.morin@orange.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=orange.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=orange.com header.i=@orange.com header.a=rsa-sha256
 header.s=orange002 header.b=TpQaRaAO
Received: from smtp-out.orange.com (smtp-out.orange.com [80.12.126.236])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2E36B60639
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 06:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=orange.com; i=@orange.com; q=dns/txt; s=orange002;
 t=1796710995; x=1828246995;
 h=date:to:cc:subject:message-id:references:mime-version:
 in-reply-to:content-transfer-encoding:from;
 bh=HWMdGlUpLTKKuqpdUvFgG+wPs/pYZ5mgmnjUoLMmn2Q=;
 b=TpQaRaAOqA8s8WKD0fivMQEdtSm0NrtOEiQhZMo3VdbvZLt93t4BDwgg
 LEhH66M5unf/a8g7T6OAXRbpmRlmsiszIHtdsPe3FeVhEiQD9s7Ojesjq
 BFZ4cawsPtbGA34oztxFcY8Fam6QI98ElCImEnHfIbPp/Pr6jC67gE81z
 3o2uipTqiWSvEmAyDD5aVYOalZTb3OlgUpNBaWyVVQB29mn8ihYd4cnLp
 6bNv1NgtfCBt4A4bea2n4Fp0Omxr7Vg6UPf9nPxjA1VDHRqsR8NJRjnCb
 FOtxYLEqoJpCwhfDFBzLQBqNGXcFMHbOCGqI7DmiaMxSziwZ1zEj4lh/X Q==;
X-CSE-ConnectionGUID: Hb1B2W1HQCeznoP/RNeHQg==
X-CSE-MsgGUID: BwWQMpaaR7uNb2vK3v4M3g==
Received: from unknown (HELO opfedv1rlp0c.nor.fr.ftgroup) ([x.x.x.x]) by
 smtp-out.orange.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 08 Dec 2026 07:23:12 +0100
Received: from unknown (HELO OPE16NORMBX506.corporate.adroot.infra.ftgroup)
 ([x.x.x.x]) by opfedv1rlp0c.nor.fr.ftgroup with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:23:12 +0100
Received: from yd-6wlzhs3 [x.x.x.x] by
 OPE16NORMBX506.corporate.adroot.infra.ftgroup
 [x.x.x.x] with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57;
 Tue, 8 Dec 2026 07:23:10 +0100
Received: by yd-6wlzhs3 (sSMTP sendmail emulation);
 Tue, 08 Dec 2026 07:23:10 +0100
From: yann.morin@orange.com
X-CSE-ConnectionGUID: An3Z4W4DQ/CZexDNT1B5yg==
X-CSE-MsgGUID: +Cd8aX6aT/SfDjyZkuVVaQ==
X-IronPort-AV: E=Sophos;i="6.29,85,1794870000"; d="scan'208";a="512760331"
Date: Tue, 8 Dec 2026 07:23:10 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
CC: <buildroot@buildroot.org>, Vincent Fazio <vfazio@xes-inc.com>
Message-ID: <axeiTvJH1ZBPhhxR@yd-6wlzhs3>
References: <cover.1789706718.git.yann.morin@orange.com>
 <71588ea1ac7d7cc7f5f5f30fcb9c02e84ec12ccd.1789706718.git.yann.morin@orange.com>
 <4dd1173c-9f9f-4285-b3c2-bff2d147a140@bubu1.eu>
 <axegZ0Cw8liccoGY@yd-6wlzhs3>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axegZ0Cw8liccoGY@yd-6wlzhs3>
X-ClientProxiedBy: OPE16NORMBX504.corporate.adroot.infra.ftgroup
 (10.115.26.28) To OPE16NORMBX506.corporate.adroot.infra.ftgroup
 (10.115.27.26)
Subject: Re: [Buildroot] [PATCH 2/2 v2] support/scripts/size-stats: properly
 assign pre-compiled .pyc files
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TWFyY3VzLCBBbGwsCgpPbiAyMDI2LTEyLTA4IDA3OjE1ICswMTAwLCBNT1JJTiBZYW5uIElOTk9W
L0lULVMgc3Bha2UgdGh1c2x5Ogo+IE9uIDIwMjYtMTItMDggMDQ6MDcgKzAxMDAsIE1hcmN1cyBI
b2ZmbWFubiBzcGFrZSB0aHVzbHk6Cj4gPiBPbiA5LzE4LzI2IDA2OjQ1LCB5YW5uLm1vcmluQG9y
YW5nZS5jb20gd3JvdGU6Cj4gPiA+IEZyb206ICJZYW5uIEUuIE1PUklOIiA8eWFubi5tb3JpbkBv
cmFuZ2UuY29tPgo+ID4gPiBTaW5jZSBjb21taXQgM2ZlZDQyNDU2NjkzIChwYWNrYWdlL3B5dGhv
bjM6IHVzZSB0aGUgcHJvdmlkZWQgcHljCj4gPiA+IGNvbXBpbGVyKSwgd2UgYWJpZGUgYnkgdGhl
IFBFUCAzMTQ3IGd1aWRlbGluZXMgb24gd2hlcmUgdGhlIHB5YyBmaWxlcwo+ID4gPiBhcmUgbG9j
YXRlZC4gSW4gcHJhY3RpY2UsIHRoaXMgbWVhbnMgdGhhdDoKPiBbLS1TTklQLS1dCj4gPiA+IEFk
ZCBzdXBwb3J0IGZvciB0aGlzIGxheW91dCBpbiB0aGUgc2l6ZS1zdGF0cyBzY3JpcHQuCj4gWy0t
U05JUC0tXQo+IElmIHdlIGRvIG5vdCBoYXZlIGhvc3QtcHl0aG9uLCB0aGVuIHdlIGNhbid0IGhh
dmUgLnB5YyBmaWxlcywgdGh1cyB3ZQo+IHdvbid0IG5lZWQgdGhlIGFzc29jaWF0aW9uIGZyb20g
LnB5IGZpbGVzLiBBbmQgc28gd2UgY2FuIHJ1biB3aXRoIHRoZQo+IGhvc3QgcHl0aG9uLgoKWWV0
LCBjYWNoZV9mcm9tX3NvdXJjZSgpIHdvdWxkIGdldCBjYWxsZWQsIGFuZCB0aGF0IG5lZWRzIHRv
IGV4aXN0LiBJdAp3YXMgYWRkZWRkIGluIHB5dGhvbiAzLjQsIHdoaWNoIGhhcHBlbnMgdG8gYmUg
dGhlIG1pbmltdW0gdmVyc2lvbiB3ZQphbHJlYWR5IHJlcXVpcmU6CgogICAgJCBnaXQgZ3JlcCBC
UjJfUFlUSE9OM19WRVJTSU9OX01JTgogICAgc3VwcG9ydC9kZXBlbmRlbmNpZXMvY2hlY2staG9z
dC1weXRob24zLm1rOkJSMl9QWVRIT04zX1ZFUlNJT05fTUlOID0gMy40CgpTbyBhbGwgaXMgd2Vs
bC4KCldlbGwsIHN1cHBvcnQgZm9yIG9wdGltaXNhdGlvbiB3YXMgb25seSBhZGRlZCBpbiAzLjUs
IGJ1dCB3ZSBjdXJyZW50bHkKZG8gbm90IG9wdGltaXNlIGJ5dGUgY29kZSwgc28gd2UncmUgc3Rp
bGwgc2FmZS4KCkFsc28sIGlmIG5vdGhpbmcgbmVlZHMgaG9zdC1weXRob24sIHRoZW4gd2UgZG8g
bm90IGV2ZW4gY2hlY2sgdGhhdCB0aGUKaG9zdCBweXRob24gaXMgYXQgbGVhc3QgMy40LCBzbyBt
ZWguLi4gVGhlIGNvZGUgd2lsbCBhaHZlIHRvIGhhbmRsZQpjYWNoZV9mcm9tX3NvdXJjZSgpIG5v
dCBleGlzdGluZy4uLgoKUmVnYXJkcywKWWFubiBFLiBNT1JJTi4KCi0tIAogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICDila3ilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDila4K4pWt4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSs4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSkICAgICAgIF8gICDwn4yV4pSc4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pWuCuKUgiAgWWFubiBFLiBNT1JJ
TiAg4pSCIFJlYWwtVGltZSBFbWJlZGRlZCDilIIgICAgX18vICkgICAg4pSCIC8iXCBBU0NJSSBS
SUJCT04g4pSCCuKUgiAgICAgICAgICAgICAgICAg4pSCIFNvZnR3YXJlICBEZXNpZ25lciDilIIg
IF8vIC0gLycgICAg4pSCIFwgLyBDQU1QQUlHTiAgICAg4pSCCuKUgiArMzMgNjM4LjQxMS4yNDUg
4pWw4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSkIChfICAgIGAtLSwgIOKUgiAgWCAgQUdBSU5TVCAgICAgIOKUggrilIIgeWFubi5t
b3JpbiAoYXQpIG9yYW5nZS5jb20gICAgICAgICAgIOKUgl89IiAgICAsLS0nICDilIIgLyBcIEhU
TUwgTUFJTCAgICDilIIK4pWw4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSkICAgICAgLyAgICAgIOKUnOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKVrwogICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICDilbDilIDilIDilIDilIDilIDilLTilIDilIDilIDilIDilIDi
lIDilIDila8KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fDQpDZSBtZXNzYWdlIGV0IHNlcyBwaWVjZXMgam9pbnRlcyBwZXV2ZW50IGNvbnRlbmlyIGRl
cyBpbmZvcm1hdGlvbnMgY29uZmlkZW50aWVsbGVzIG91IHByaXZpbGVnaWVlcyBldCBuZSBkb2l2
ZW50IGRvbmMNCnBhcyBldHJlIGRpZmZ1c2VzLCBleHBsb2l0ZXMgb3UgY29waWVzIHNhbnMgYXV0
b3Jpc2F0aW9uLiBTaSB2b3VzIGF2ZXogcmVjdSBjZSBtZXNzYWdlIHBhciBlcnJldXIsIHZldWls
bGV6IGxlIHNpZ25hbGVyDQphIGwnZXhwZWRpdGV1ciBldCBsZSBkZXRydWlyZSBhaW5zaSBxdWUg
bGVzIHBpZWNlcyBqb2ludGVzLiBMZXMgbWVzc2FnZXMgZWxlY3Ryb25pcXVlcyBldGFudCBzdXNj
ZXB0aWJsZXMgZCdhbHRlcmF0aW9uLA0KT3JhbmdlIGRlY2xpbmUgdG91dGUgcmVzcG9uc2FiaWxp
dGUgc2kgY2UgbWVzc2FnZSBhIGV0ZSBhbHRlcmUsIGRlZm9ybWUgb3UgZmFsc2lmaWUuIE1lcmNp
Lg0KDQpUaGlzIG1lc3NhZ2UgYW5kIGl0cyBhdHRhY2htZW50cyBtYXkgY29udGFpbiBjb25maWRl
bnRpYWwgb3IgcHJpdmlsZWdlZCBpbmZvcm1hdGlvbiB0aGF0IG1heSBiZSBwcm90ZWN0ZWQgYnkg
bGF3Ow0KdGhleSBzaG91bGQgbm90IGJlIGRpc3RyaWJ1dGVkLCB1c2VkIG9yIGNvcGllZCB3aXRo
b3V0IGF1dGhvcmlzYXRpb24uDQpJZiB5b3UgaGF2ZSByZWNlaXZlZCB0aGlzIGVtYWlsIGluIGVy
cm9yLCBwbGVhc2Ugbm90aWZ5IHRoZSBzZW5kZXIgYW5kIGRlbGV0ZSB0aGlzIG1lc3NhZ2UgYW5k
IGl0cyBhdHRhY2htZW50cy4NCkFzIGVtYWlscyBtYXkgYmUgYWx0ZXJlZCwgT3JhbmdlIGlzIG5v
dCBsaWFibGUgZm9yIG1lc3NhZ2VzIHRoYXQgaGF2ZSBiZWVuIG1vZGlmaWVkLCBjaGFuZ2VkIG9y
IGZhbHNpZmllZC4NClRoYW5rIHlvdS4KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290
Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJv
b3QK
