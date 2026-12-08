Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5257606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 09:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kWPwb5PF;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=orange.com header.i=@orange.com header.a=rsa-sha256 header.s=orange002 header.b=lHOuRbtN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A330640598;
	Tue,  8 Dec 2026 09:09:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eHV0vo6yNG-I; Tue,  8 Dec 2026 09:09:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8A5BF40505
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796720988;
	b=Jy+0fV0IH9O8+sivK8cqNXmoIwsqmUHasTyv50o3t1Vp+cxriFi1cKlplOjZ0NJjNFuU
	 CrJOEfiABA60VcTOl0mHmS1kn3112Kakg3XOjIwktNwbkGz0CLZteETxyXjgfww+enreH
	 9Lt8vXsaHsoTddHPwGY4ZqK39UNLYgsOwtYIcgOuV2IKkbZjxlTLQMbGZdczoJE6YjC/d
	 NNztz07hVQCDzAjG2CXK18lzmrlRAN7cKhvqGqGOowL64gxp5BXU2txHfpW4bqQg2/EdG
	 calwEvPO/WaVvZFVGraWAxoLTXdgGxxRwMS4dmX4ONBQUGYZuWr4derjX0bqA3JTOOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796720988;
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
	bh=bECCDOaOg5jv+EMxH7hEHxM7Ny6OB3yOtMwapzsYtjA=;
	b=pul/U1FJlQn9tDvpLrx3LG7skkA76zI6SLLXE/jWkojjrJPoQ5Ahx2OUKm2s2FVzgbJl
	 kBNLhkVYXmmG3ragV2zZaIiXdLhYHfR7w7yWYNc9oizZh+1RI+W8RFOrT+8cxoaoFit7B
	 +MKULU44/G6BXg6Y1CMCmeSnY2WVDyozUl6R3pZqziSVN5tCkW8y4xt17GJMqEcUyNIuA
	 MBBQPAF4YiI5rR50Y/LW1QjJcKTH63B2bq1CmmiEc5J2Mep1+lchM25kPHYLIqOaaxSAF
	 W0CLQaNknHVZmhKxBENavnZLj7DS/I14kzvwN+i8kXNM39g5baTbmZ5cOGCqCq4p4xg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796720988;
	bh=bECCDOaOg5jv+EMxH7hEHxM7Ny6OB3yOtMwapzsYtjA=;
	h=From:Date:To:CC:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kWPwb5PFMKBTCA1CjbEvJ8Ed7VEQwQZCOp7YTqJRCjCI9MP/TC1oz38ycRI11TFgm
	 Z7JiSzv56l9+TUwqvnjUcZtQOh7AElVaKHtlpsBlFt9TR8zZR0yGLt0M7KmkFhtgld
	 5e99FKIyoJbMcFEh8+5ypTJWbxyiEoz2opX9lH30eI4WUFGMfUiWstEp6jZf7jZRz4
	 cMmG5aF/zRi0z6J83Wu66IMEw3MNE4GF/H1zqrtSxrXNPGP4nFs8x49E1iEnW2p1OO
	 ujiXxeUwz/iY6UPgVKxlTeqn+k5otJXNSyiLwR3R2b2gSLOBjXnpuH/bWeJaPK3PrQ
	 decPyFJBd0WXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8A5BF40505;
	Tue,  8 Dec 2026 09:09:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 01E962FF
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 09:09:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E7B5A400B4
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 09:09:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9s62OwTR4M0C for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 09:09:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AEBDF40087
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.12.126.236
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.12.126.236;
 helo=smtp-out.orange.com; envelope-from=yann.morin@orange.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=orange.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=orange.com header.i=@orange.com header.a=rsa-sha256
 header.s=orange002 header.b=lHOuRbtN
Received: from smtp-out.orange.com (smtp-out.orange.com [80.12.126.236])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AEBDF40087
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 09:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=orange.com; i=@orange.com; q=dns/txt; s=orange002;
 t=1796720986; x=1828256986;
 h=date:to:cc:subject:message-id:references:mime-version:
 in-reply-to:content-transfer-encoding:from;
 bh=kLUB7ik0QkG+BBl9tj1nMmMMhWBUAf3isDRxg8GVVJc=;
 b=lHOuRbtNWmzTBMKkvRcf5TpNOjsaJLn7QNRJbv1cKczuuET2Zcm3iiCX
 DfiFslcXM18N5c/E1BfTwlZF2X0Lhug6t59JS5NPBUPykRw7HNy7O7p9A
 O3TKl/ICiEDtixPxRFCBjaBdWlh4RMIxQZCHrDWFK/+VAyeUTZyNFQezh
 3C6NanY+HpWHGE4viCTGduUOQnE0cjgUCDZDWCaoOdHteAzxeuQRgRPmg
 wT84oUbPPSkLkWR6Dg9Jh7sw9TM0YNiOLFrJQy8cUq3QACIXcWrWVYfHP
 Sr5mWugkps/JOQiUdZm7xPJHyqKWgqLKelpyBvnCm2dSxzwF0PdSlqzvV w==;
X-CSE-ConnectionGUID: 2poXNK4GQpy+mY/wvWVO/w==
X-CSE-MsgGUID: 9EI1kDf8RP6Sk0DIdLmqyw==
Received: from unknown (HELO opfedv1rlp0f.nor.fr.ftgroup) ([x.x.x.x]) by
 smtp-out.orange.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 08 Dec 2026 10:09:43 +0100
Received: from unknown (HELO OPE16NORMBX506.corporate.adroot.infra.ftgroup)
 ([x.x.x.x]) by opfedv1rlp0f.nor.fr.ftgroup with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:09:41 +0100
Received: from yd-6wlzhs3 [x.x.x.x] by
 OPE16NORMBX506.corporate.adroot.infra.ftgroup
 [x.x.x.x] with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57;
 Tue, 8 Dec 2026 10:09:39 +0100
Received: by yd-6wlzhs3 (sSMTP sendmail emulation);
 Tue, 08 Dec 2026 10:09:39 +0100
From: yann.morin@orange.com
X-CSE-ConnectionGUID: jDSA9RobTF655groK8H9Qw==
X-CSE-MsgGUID: 1Gyox1BJRpOuK/MAZY/Duw==
X-IronPort-AV: E=Sophos;i="6.29,85,1794870000"; d="scan'208";a="509316146"
Date: Tue, 8 Dec 2026 10:09:39 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
CC: <buildroot@buildroot.org>, Vincent Fazio <vfazio@xes-inc.com>
Message-ID: <axfJU-wQJa9QB5PJ@yd-6wlzhs3>
References: <cover.1789706718.git.yann.morin@orange.com>
 <71588ea1ac7d7cc7f5f5f30fcb9c02e84ec12ccd.1789706718.git.yann.morin@orange.com>
 <4dd1173c-9f9f-4285-b3c2-bff2d147a140@bubu1.eu>
 <axegZ0Cw8liccoGY@yd-6wlzhs3>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axegZ0Cw8liccoGY@yd-6wlzhs3>
X-ClientProxiedBy: ope16normbx505.corporate.adroot.infra.ftgroup
 (10.115.27.25) To OPE16NORMBX506.corporate.adroot.infra.ftgroup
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,UNPARSEABLE_RELAY autolearn=ham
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
U05JUC0tXQo+ID4gVGhpcyBhcHByb2FjaCBoYXMgb25lIGFubm95aW5nIHByb2JsZW06IFRoaXMg
c2NyaXB0IGlzIGV4ZWN1dGVkIGJ5IHRoZQo+ID4gc3lzdGVtIHB5dGhvbiwgd2hpY2ggaW4gbXkg
Y2FzZSBpcyBzdGlsbCBweXRob24gMy4xNCwgd2hpbGUgaXQgbmVlZHMgdG8gd29yawo+ID4gd2l0
aCB0aGUgaG9zdC90YXJnZXQgcHl0aG9uIGxheW91dCwgd2hpY2ggaXMgY3VycmVudGx5IGF0IDMu
MTUuCj4gPiBTbyB0aGlzIGNhbiBvbmx5IGV2ZXIgYWNjaWRlbnRhbGx5IG1hdGNoLCB1bmxlc3Mg
d2UgcnVuIHRoaXMgdW5kZXIKPiA+IGhvc3QtcHl0aG9uICh3aGljaCBpcyBhbGwga2luZHMgb2Yg
YmFkKSwgaWYgSSdtIHVuZGVyc3RhbmRpbmcgdGhpcwo+ID4gY29ycmVjdGx5PwpbLS1TTklQLS1d
Cj4gV2hhdCBhYm91dCB0aGlzIHRvdGFsbHktdW50ZXN0ZWQtYW5kLXdoaXBwZWQtYXQtNi01MC1p
bi10aGUtbW9ybmluZwo+IHBhdGNobGV0Ogo+ICAgICBkaWZmIC0tZ2l0IGEvTWFrZWZpbGUgYi9N
YWtlZmlsZQo+ICAgICBpbmRleCA0MmFjMzFmMDdjLi4xZjZhMjc2YjlhIDEwMDY0NAo+ICAgICAt
LS0gYS9NYWtlZmlsZQo+ICAgICArKysgYi9NYWtlZmlsZQo+ICAgICBAQCAtOTIyLDYgKzkyMiw3
IEBAIGdyYXBoLWRlcGVuZHM6IGdyYXBoLWRlcGVuZHMtcmVxdWlyZW1lbnRzCj4gICAgICAuUEhP
Tlk6IGdyYXBoLXNpemUKPiAgICAgIGdyYXBoLXNpemU6Cj4gICAgICAJJChRKW1rZGlyIC1wICQo
R1JBUEhTX0RJUikKPiAgICAgKwkkKGlmICQoQlIyX1BBQ0tBR0VfUFlUSE9OMyksJChIT1NUX0RJ
UikvYmluL3B5dGhvbiQoUFlUSE9OM19WRVJTSU9OX01BSk9SKSxweXRob24zKSBcCj4gICAgICAJ
JChRKSQoVE9QRElSKS9zdXBwb3J0L3NjcmlwdHMvc2l6ZS1zdGF0cyAtLWJ1aWxkZGlyICQoQkFT
RV9ESVIpIFwKPiAgICAgIAkJLS1ncmFwaCAkKEdSQVBIU19ESVIpL2dyYXBoLXNpemUuJChCUl9H
UkFQSF9PVVQpIFwKPiAgICAgIAkJLS1maWxlLXNpemUtY3N2ICQoR1JBUEhTX0RJUikvZmlsZS1z
aXplLXN0YXRzLmNzdiBcCgoKTm9wZSBub3BlIG5vcGUuIFdlJ2QgbmVlZCB0byBoYXZlIGhvc3Qt
cHl0aG9uLW1hdHBsb3RsaWIgYXMgd2VsbCwgYW5kCnRoaXMgaGFzIG1hbnkgZGVwZW5kZW5jaWVz
LCBzb2VtIG9mIHdoaWNoIGNvbXBpbGVkLgoKU28gd2UnbGwgaGF2ZSB0byB3b3JrIHdpdGggdGhl
IGhvc3QgcHl0aG9uLCBhbmQgd2UgbXVzdCBub3QgdXNlIG91cgpob3N0LXB5dGhvbi4gTWVoLiBJ
J2xsIGxvb2sgaW50byB0aGF0LgoKUmVnYXJkcywKWWFubiBFLiBNT1JJTi4KCi0tIAogICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICDila3ilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDila4K4pWt4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSs4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSkICAgICAgIF8gICDwn4yV4pSc4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pWuCuKUgiAgWWFubiBF
LiBNT1JJTiAg4pSCIFJlYWwtVGltZSBFbWJlZGRlZCDilIIgICAgX18vICkgICAg4pSCIC8iXCBB
U0NJSSBSSUJCT04g4pSCCuKUgiAgICAgICAgICAgICAgICAg4pSCIFNvZnR3YXJlICBEZXNpZ25l
ciDilIIgIF8vIC0gLycgICAg4pSCIFwgLyBDQU1QQUlHTiAgICAg4pSCCuKUgiArMzMgNjM4LjQx
MS4yNDUg4pWw4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSkIChfICAgIGAtLSwgIOKUgiAgWCAgQUdBSU5TVCAgICAgIOKUggrilIIg
eWFubi5tb3JpbiAoYXQpIG9yYW5nZS5jb20gICAgICAgICAgIOKUgl89IiAgICAsLS0nICDilIIg
LyBcIEhUTUwgTUFJTCAgICDilIIK4pWw4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSkICAgICAgLyAgICAgIOKUnOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKVrwogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICDilbDilIDilIDilIDilIDilIDilLTilIDilIDilIDi
lIDilIDilIDilIDila8KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fDQpDZSBtZXNzYWdlIGV0IHNlcyBwaWVjZXMgam9pbnRlcyBwZXV2ZW50IGNvbnRl
bmlyIGRlcyBpbmZvcm1hdGlvbnMgY29uZmlkZW50aWVsbGVzIG91IHByaXZpbGVnaWVlcyBldCBu
ZSBkb2l2ZW50IGRvbmMNCnBhcyBldHJlIGRpZmZ1c2VzLCBleHBsb2l0ZXMgb3UgY29waWVzIHNh
bnMgYXV0b3Jpc2F0aW9uLiBTaSB2b3VzIGF2ZXogcmVjdSBjZSBtZXNzYWdlIHBhciBlcnJldXIs
IHZldWlsbGV6IGxlIHNpZ25hbGVyDQphIGwnZXhwZWRpdGV1ciBldCBsZSBkZXRydWlyZSBhaW5z
aSBxdWUgbGVzIHBpZWNlcyBqb2ludGVzLiBMZXMgbWVzc2FnZXMgZWxlY3Ryb25pcXVlcyBldGFu
dCBzdXNjZXB0aWJsZXMgZCdhbHRlcmF0aW9uLA0KT3JhbmdlIGRlY2xpbmUgdG91dGUgcmVzcG9u
c2FiaWxpdGUgc2kgY2UgbWVzc2FnZSBhIGV0ZSBhbHRlcmUsIGRlZm9ybWUgb3UgZmFsc2lmaWUu
IE1lcmNpLg0KDQpUaGlzIG1lc3NhZ2UgYW5kIGl0cyBhdHRhY2htZW50cyBtYXkgY29udGFpbiBj
b25maWRlbnRpYWwgb3IgcHJpdmlsZWdlZCBpbmZvcm1hdGlvbiB0aGF0IG1heSBiZSBwcm90ZWN0
ZWQgYnkgbGF3Ow0KdGhleSBzaG91bGQgbm90IGJlIGRpc3RyaWJ1dGVkLCB1c2VkIG9yIGNvcGll
ZCB3aXRob3V0IGF1dGhvcmlzYXRpb24uDQpJZiB5b3UgaGF2ZSByZWNlaXZlZCB0aGlzIGVtYWls
IGluIGVycm9yLCBwbGVhc2Ugbm90aWZ5IHRoZSBzZW5kZXIgYW5kIGRlbGV0ZSB0aGlzIG1lc3Nh
Z2UgYW5kIGl0cyBhdHRhY2htZW50cy4NCkFzIGVtYWlscyBtYXkgYmUgYWx0ZXJlZCwgT3Jhbmdl
IGlzIG5vdCBsaWFibGUgZm9yIG1lc3NhZ2VzIHRoYXQgaGF2ZSBiZWVuIG1vZGlmaWVkLCBjaGFu
Z2VkIG9yIGZhbHNpZmllZC4NClRoYW5rIHlvdS4KX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVp
bGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9i
dWlsZHJvb3QK
