Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC06606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 01:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RW/Qj5S8;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=m0fJrgwO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CF2E180BAD;
	Fri,  1 Jan 2027 01:03:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XloaJM5sQvIn; Fri,  1 Jan 2027 01:03:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2EF1880B92
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798765419;
	b=LHaUofaEINRjYZlLTmqaFupt/IZvhpeAnMUWxoeF4uxb3uD3sq9+axuOHlw9gaEWx7Ac
	 qKLKoI2rQIKycthreBhN2a04GemKh3yeOQqTwjzf9c4Dr7lXKcBs9/WKOJuTB74CuxbfL
	 qZqV04XyJDahr/BeDVge1Pgj4CUvd+dO09sBWVeuccU8MMiu2o/eYM+J4t4sc9zCqZZjF
	 4SKfz7EuAiyGibWIxGLV9epZHPomIxnF3jy+nwe6yXM5ZiBNV6rJWBZlvAcfdRN+Hu1MG
	 w4VlrptdxJ2BhEGoDqD5h+KDR1DhzXLrEEYooEs0XiB6dlz6gsjXpGPsZzlMSDUB+/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798765419;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:Mime-Version:Date:Message-Id:References:
	 In-Reply-To:To:X-Mailer:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=LRWoeB3qx+COhO8yfmFpBwIlnR3V3ujVbwp8QaDtyvY=;
	b=KLz+uOYSEbJ6TPqUBCU02fg0KECuWnKS3UuiqvkBtUPhtUA8lRgXZ4+NlfFYOqywcG3s
	 yJdOiX5zr5ygrsEqZMaiDppuwkRkeONERhuBM95oMssX9oM+h3L1/gIxBhnVt5BsZR2XO
	 5mqwukPA1vcuMWsoSwJPKtC/dnt5VGfUFe3E5wzmNwFJkwR5QqHfh3A3O7MlBNcLOHrhU
	 ZXhKd77cwZCpnHPunMhPejlpmuuo2vQEx9sjhA8Xp6IRHtJcq0Mgh0PyvoMSKmOBynHGt
	 SB0haSwD9yzqrJZuJhaSmQh+o5fdReGrS8faEUBh2im+lrtDnqnzLqzOIR0dt0+oy3g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798765419;
	bh=LRWoeB3qx+COhO8yfmFpBwIlnR3V3ujVbwp8QaDtyvY=;
	h=From:Date:References:In-Reply-To:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=RW/Qj5S8jQTPcObhSyVU8x7CU3crjroN2sXH4MEAqg3fbz/xQ4XKrEw7rGXk9O3cb
	 FotxkEciNge5d9eCqkhm85M4lhIcdl7eCGxjSBJd7nhQ5FC6A+cSUzcHFVrkDr1H0X
	 LoNJbxIeRcEyTDZa9SwWBDplD59DC6gnngltttXmiL9kwn81cr4auQd+ouBHEojeoe
	 Sm5hx0JTZ+1EDgTCfckxilfCGyGdYjuYJcjJuq7NTA5ZJfCRYayp50+eUS2qzTp8E4
	 O+mBUTWlM2i+mr7WW/7Lce6dlfQIsH/szuQVdyGDOYuonzBiB24swl2Ig9U9Xjn5JX
	 iKxGpIuPUoVmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2EF1880B92;
	Fri,  1 Jan 2027 01:03:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EBA1D1184
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 01:03:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DCF31402BA
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 01:03:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8qnwqTjG25nf for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 01:03:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 611E04007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.132;
 helo=smtpcmd04132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=m0fJrgwO
Received: from smtpcmd04132.aruba.it (smtpcmd04132.aruba.it [62.149.158.132])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 611E04007C
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 01:03:33 +0000 (UTC)
Received: from smtpclient.apple ([80.183.149.96]) by Aruba SMTP with ESMTPSA
 id jR3KxgTWLtleFjR3Kxy1Nb; Fri, 01 Jan 2027 02:03:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798765410; bh=254bQVxmTh4tnP4HVW3kmEi1whPbpVtt5Bd/yrASLXM=;
 h=Content-Type:From:Mime-Version:Subject:Date:To;
 b=m0fJrgwOtTcGT0tcM2l8d5P9zCAAJPVP6re6tkuaJ6eIuPUoDHWy6NxaIRw4P6KTt
 VDyIvFDxsGciaw0qt5JJXGLvyTUjogdsnUl3HGBYahXT29wlxHuUf4YLhK2dQB9MbE
 OeB5/QaNFJCs7a2P1r9c6+64OCY1MeBl5HpYaHDkuXev1vaQlRYO4wfzT9nZANo53S
 xLJrenON6VJGweFGj6Y5+7BdQEYwn9bp/4YIlySRcHkp/CoBKPd+kmz7CBEwQ8PkEa
 3pI65xoLgNMhyO8VNNu9RAUzhFtcCZ51yzSjpLwNvr/FVzljsnOea39mCsP0/H+IJU
 qptp74iSqNLoA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Date: Fri, 1 Jan 2027 02:03:30 +0100
Message-Id: <73219349-956E-4C32-A1F8-500130E7E9F7@benettiengineering.com>
References: <20270101005848.2232817-1-yegorslists@googlemail.com>
In-Reply-To: <20270101005848.2232817-1-yegorslists@googlemail.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
X-Mailer: iPhone Mail (24C101)
X-CMAE-Envelope: MS4xfG3lWYGzrxKBBnqYNVzbqpk2RBfQg+PUcXYcBThYsepd+tBGFy+o4uTb04g33HUBJALS6aycXLC4M2Z7z9uKa6fWpqJBMwhlhTRdYLg+KKypmT7QL/Gc
 XPpSY0IvyAsqAFVmHfYKIbMOAVJqf+n3E7wO8GT6kmIlkod5E92HYOZSL434vxQs+MpvEAy0Jv/wvSzPSZxukFLmVZJLwGDSorTaumsvOVVI5+K/14b/OGl8
 Gh23C+JnExhpkaGJ0tR1ihW138fecvWUdbxhlX1S4Vmvp9Ev/9V2mU1Ftgk0x5HymV4HtoXA/O5ziaChcfV1jQ==
Subject: Re: [Buildroot] [PATCH v2] package/dt-utils: download from git
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Marcin Niestroj <m.niestroj@grinn-global.com>, buildroot@buildroot.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_DEVICE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Cj4gSWwgZ2lvcm5vIDEgZ2VuIDIwMjcsIGFsbGUgb3JlIDAxOjU4LCBZZWdvciBZZWZyZW1vdiA8
eWVnb3JzbGlzdHNAZ29vZ2xlbWFpbC5jb20+IGhhIHNjcml0dG86Cj4gCj4g77u/Z2l0LnBlbmd1
dHJvbml4LmRlIG5vdyBhbnN3ZXJzIGNnaXQgc25hcHNob3QgZG93bmxvYWRzIHdpdGggNDAzCj4g
Rm9yYmlkZGVuLiBGZXRjaCB0aGUgdjIwMjMuMTEuMCB0YWcgb3ZlciBnaXQgaW5zdGVhZDsgdGhl
IHRyZWUgaXMKPiBpZGVudGljYWwgdG8gdGhlIHNuYXBzaG90LCBhbmQgdGhlIG5ldyB0YXJiYWxs
IG5hbWUgYXZvaWRzIGNoYW5naW5nCj4gdGhlIGhhc2ggb2YgdGhlIGV4aXN0aW5nIGR0LXV0aWxz
LTIwMjMuMTEuMC50YXIueHouCj4gCj4gQWZmZWN0cyAyMDIyLjAyIGFuZCBsYXRlciwgaW5jbHVk
aW5nIGFsbCBtYWludGFpbmVkIGJyYW5jaGVzLgo+IAo+IEZpeGVzOgo+IGh0dHBzOi8vYXV0b2J1
aWxkLmJ1aWxkcm9vdC5vcmcvcmVzdWx0cy9hODBkZjYxYmM2ZGE3OGMwZWYzNjhkNjRkYTJmOWQ0
NzExMThhOGFmCj4gCj4gRml4ZXM6IGUzM2NkNTdiMjUxNTY3NWQ5YWExYTlhYmRmZGY4YjIxMDI1
NzA1ZWEgKCJwYWNrYWdlL2R0LXV0aWxzOiB1c2Ugc25hcHNob3QgdGFyYmFsbCIpCj4gQXNzaXN0
ZWQtYnk6IENsYXVkZTpjbGF1ZGUtb3B1cy01LTUKPiBTaWduZWQtb2ZmLWJ5OiBZZWdvciBZZWZy
ZW1vdiA8eWVnb3JzbGlzdHNAZ29vZ2xlbWFpbC5jb20+CgpSZXZpZXdlZC1ieTogR2l1bGlvIEJl
bmV0dGkgPGdpdWxpby5iZW5ldHRpQGJlbmV0dGllbmdpbmVlcmluZy5jb20+CgpCZXN0IHJlZ2Fy
ZHMKR2l1bGlvCgo+IC0tLQo+IENoYW5nZXMgdjEgLT4gdjI6Cj4gLSBkb3dubG9hZCB0aGUgdGFn
IG92ZXIgZ2l0IGluc3RlYWQgb2Ygc3dpdGNoaW5nIHRvIHRoZSByZWxlYXNlCj4gIHRhcmJhbGws
IHdoaWNoIGhhcyB0aGUgc2FtZSBuYW1lIGJ1dCBhIGRpZmZlcmVudCBoYXNoIChyZXBvcnRlZCBi
eQo+ICBHaXVsaW8gQmVuZXR0aSkKPiAKPiBwYWNrYWdlL2R0LXV0aWxzL2R0LXV0aWxzLmhhc2gg
fCAyICstCj4gcGFja2FnZS9kdC11dGlscy9kdC11dGlscy5tayAgIHwgNiArKystLS0KPiAyIGZp
bGVzIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0t
Z2l0IGEvcGFja2FnZS9kdC11dGlscy9kdC11dGlscy5oYXNoIGIvcGFja2FnZS9kdC11dGlscy9k
dC11dGlscy5oYXNoCj4gaW5kZXggYWY5NjQ2MDZmZS4uYjY0OGE1NWI3ZCAxMDA2NDQKPiAtLS0g
YS9wYWNrYWdlL2R0LXV0aWxzL2R0LXV0aWxzLmhhc2gKPiArKysgYi9wYWNrYWdlL2R0LXV0aWxz
L2R0LXV0aWxzLmhhc2gKPiBAQCAtMSw1ICsxLDUgQEAKPiAjIExvY2FsbHkgY29tcHV0ZWQKPiAt
c2hhMjU2ICA1YTFhY2U3NTliMzdjNGI1MTM4NzM4YWUwZmEwMzU3NGIxZjU1ZGEwMWEwZmFhODhh
YWZmMDQxN2QyNzVjYzBlICBkdC11dGlscy0yMDIzLjExLjAudGFyLnh6Cj4gK3NoYTI1NiAgNjQ1
Y2I0ODY5MjczNTkzZDFiOWVhNTE5NGNmYTc2NDhmODZlZmUzMTkzMTNlNWZhMzFkZjZjZGU5Mzgw
NzU5NCAgZHQtdXRpbHMtdjIwMjMuMTEuMC1naXQ0LnRhci5nego+IHNoYTI1NiAgYTIwMTBmMzQz
NDg3ZDNmNzYxOGFmZmU1NGY3ODlmNTQ4NzYwMjMzMWMwYThkMDNmNDllOWE3YzU0N2NmMDQ5OSAg
TElDRU5TRVMvQ0MwLTEuMC50eHQKPiBzaGEyNTYgIDJjOWQ3MzNjYWRiNTBlMzNjYzgzZjA1ZjFm
ZTdjYzRiNmM1ZmY3MjYwZmQ5ZWVhMWI4MzkxNTFjN2ZhNjQ3NDIgIExJQ0VOU0VTL0dQTC0yLjAt
b25seS50eHQKPiBzaGEyNTYgIGQ2ZTM3Y2I3ZWZmNmVmMTVhZTNjNDA4MmNmNDBlYWU4MGE5NGNk
NTliNjM2OTkxZDExNDlkNGE1YzlkYzM1MzcgIExJQ0VOU0VTL0dQTC0yLjAtb3ItbGF0ZXIudHh0
Cj4gZGlmZiAtLWdpdCBhL3BhY2thZ2UvZHQtdXRpbHMvZHQtdXRpbHMubWsgYi9wYWNrYWdlL2R0
LXV0aWxzL2R0LXV0aWxzLm1rCj4gaW5kZXggN2IxOTdjNTg1YS4uMTUyZDY1NThjNiAxMDA2NDQK
PiAtLS0gYS9wYWNrYWdlL2R0LXV0aWxzL2R0LXV0aWxzLm1rCj4gKysrIGIvcGFja2FnZS9kdC11
dGlscy9kdC11dGlscy5tawo+IEBAIC00LDkgKzQsOSBAQAo+ICMKPiAjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIwo+IAo+IC1EVF9VVElMU19WRVJTSU9OID0gMjAyMy4xMS4wCj4gLURUX1VUSUxTX1NP
VVJDRSA9IGR0LXV0aWxzLSQoRFRfVVRJTFNfVkVSU0lPTikudGFyLnh6Cj4gLURUX1VUSUxTX1NJ
VEUgPSBodHRwczovL2dpdC5wZW5ndXRyb25peC5kZS9jZ2l0L3Rvb2xzL2R0LXV0aWxzL3NuYXBz
aG90Cj4gK0RUX1VUSUxTX1ZFUlNJT04gPSB2MjAyMy4xMS4wCj4gK0RUX1VUSUxTX1NJVEUgPSBo
dHRwczovL2dpdC5wZW5ndXRyb25peC5kZS9naXQvdG9vbHMvZHQtdXRpbHMuZ2l0Cj4gK0RUX1VU
SUxTX1NJVEVfTUVUSE9EID0gZ2l0Cj4gRFRfVVRJTFNfTElDRU5TRSA9IENDMC0xLjAsIEdQTC0y
LjAsIEdQTC0yLjArLCBabGliCj4gRFRfVVRJTFNfTElDRU5TRV9GSUxFUyA9IFwKPiAgICBMSUNF
TlNFUy9DQzAtMS4wLnR4dCBcCj4gLS0KPiAyLjM0LjEKPiAKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRy
b290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlz
dGluZm8vYnVpbGRyb290Cg==
