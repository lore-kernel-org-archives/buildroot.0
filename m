Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7669606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BULqNPuo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=f+99qgCi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A291D80795;
	Sat, 26 Dec 2026 14:06:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fLn8JuFzLYPD; Sat, 26 Dec 2026 14:06:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D0ECD8074B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293994;
	b=l3wXFrvmNl5kaSJDdS9SvN58LAIkyWnRn5/qG9Am31MuCyWNA68K8cDTblD7jxlluyZW
	 llI6mz+kHZr3k5iTcZoFu1KusaUtpPyAm2l7x0acRJ/MOU59m7WlRAspHVqiYdOCYiFfS
	 huA4oRNm0tvyFmYf+2Bq/718RiqsRKawiFJ7lNGjTJIKllD+vir72TgxlZpGqUDmAdbyt
	 YINVxlc6v1lxyucVzxBTbBcTAmX3pYmmNw2uQKYpBR2v4wYMbHmmJN7vkBYNkm4+wqHNv
	 xzBjEc1EvR+u1xrmsCSMweeJArw98i+KTpk45E1Dq30ZvtBDWJiFAYDVShVNYEPhl7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293994;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=6dZ9y0cxASikKIZyUJYbPEqJyU0Vw5MT0kylM+Aan6k=;
	b=XDFimyzMoSKHuWCjh3doutZr1JiDQTHi09u0b3nFKjjU5dWI8STLE7SsmiF5x4AqhhhU
	 py5/OiwxOMvomL7dcIria1VQi5iFFUarz8Xlpbe5JJQ3CGl6m5mVFEiLBaXnPzIlF8aYS
	 /UqtFfga+Fjnl3LTQJXle6bbE/jAhNMtT1OvgjjAxcWdJAJbX3v9WxeDtw1It2MDylqDo
	 BZmhxfS8n1OeNvn8vee2LIy/YzhRtaTZp+1b4xJTcyEqJOguHHZ4fszL+OR70Ben0JQl6
	 yK+zZNeprjjD12we2jnEGrURYwIuUviGmbbhVExk690A9PTM75E3P+Cwip18m77imFg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293994;
	bh=6dZ9y0cxASikKIZyUJYbPEqJyU0Vw5MT0kylM+Aan6k=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BULqNPuoxrmD/gdCANWPM9vbEdlE1ea8kAEXWDir8mBrukNsUhr+gXppd0SocX9h9
	 M62N6+CL0CB4yXSBszD88N2YvGMbtmZjMEXuuusTvehBEGjkdFlfAzHS4qBCBW1z1G
	 RadFGIZQCZ3crlY5FkK1Zbxso+/WKT46j4fWzu6IoM4Ly/A18rHL3kGH3dDDVxbOhZ
	 EkAqpkRPxGURI2OMQHaA7NDBsftUjc2OUhL19W+TfnGI4+/+EtfxaXaxw9tb5xw1Lb
	 S1WBVNWm4DzSyb9fcLA7BrKvNWXD+HDBakuxdt2t/38mt6Q5uKJL0L6nEFwZU0VqT+
	 JGxWK4k6A50WA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D0ECD8074B;
	Sat, 26 Dec 2026 14:06:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 547302A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3B68D60606
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id htWLuu-ukbG2 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:06:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4F28960602
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=f+99qgCi
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4F28960602
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:31 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSPkx7WkVct6mhSPmxIJXb; Sat, 26 Dec 2026 15:06:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293991; bh=Q4Z04TYbwITRypDv3l8uq8RWoHB405Wuwd5RV5BX0gs=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=f+99qgCiDDPlO6d33EkljNLEnTJn1cnYT+oKpW8WC7qs4VKp2OPaX/g04Nfe0jt7B
 MPCJ/dC1Iqs2OE+Z25mAFDQzWfu6ohIpEwLRLT+pQ4jOwEQLgnLoc9/4MMhOUs5eJZ
 EzV92c3JerSAOgDdnaxk4k0AM8BSwv96/5AttGCZrZyeQK94doeznq/tucrR2HGKKV
 MjkiE+j8epxMQehQcarfxvHOUWmCpJz9iwaLEgjKDZuDN9R8CKbLT7GvkIpWLEA1ZP
 4F8GzoYOn2qx6cMrZxlWKTblVRFOB1Yd136JUAA5ttjPena8g6/mqqPJzUzK7tLJvK
 /a3+CN6yRdmFA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: florian.fainelli@broadcom.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261028213744.511429-10-florian.fainelli@broadcom.com>
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-10-florian.fainelli@broadcom.com>
Date: Sat, 26 Dec 2026 15:06:30 +0100
Message-ID: <179829399094.3112765.3340051571898204560@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJvD1ZSny3QKH7rsfQs1OuUW+ljdjVPNzlFAWc+9vy2VdxIH61kgrhoxVSblhpaYCiJr6fzdYAYcq8zDL9ev/dhJoxNvLCC7SIel53g1iMsBaVm2+m8r
 GF5ImlXJ3qUQ71hY7boWWyFU7PXDm5jmL6puslycYd/xUVBiXPfLPbroeWwDPJdx18jazFHYSZF9NFFZLhSOnL0vFH/DjGXtZkCsaVFz4UZjKABrj4FR7Eba
 h5EfLSkHqQxeYbxSdMe0gcCHF4E6pJqu/NdVvL466DHF/ZvD838IY0LVBIzWYRUp
Subject: Re: [Buildroot] [PATCH v2 09/23] linux: build out of tree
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRmxvcmlhbiwKCj4gK0xJTlVYX1NVUFBPUlRTX09VVF9PRl9UUkVFID0gWUVTCgpJIGxvc3Qg
YSBkaXNwb3NhYmxlIHRlc3QgZGlyZWN0b3J5IHdpdGggbGludXgtZGlyY2xlYW4uIEkgc2V0CkxJ
TlVYX09WRVJSSURFX1NSQ0RJUiB0byBhIGRpcmVjdG9yeSBJIGNyZWF0ZWQgdW5kZXIgb3V0cHV0
L3NvdXJjZSBhbmQKcHV0IGEgbWFya2VyIHRoZXJlLiBNYXN0ZXIga2VwdCBpdC4gV2l0aCB0aGlz
IHNlcmllcyB0aGUgY2xlYW51cCBydWxlCm1hdGNoZWQgdGhlIHBhdGggYW5kIHJlbW92ZWQgaXQu
IFRoZSBwYXRoIHByZWZpeCBhbG9uZSBjYW4ndCB0ZWxsIHVzIHdobwpvd25zIHRoZSB0cmVlLgoK
SSBndWFyZGVkIHRoZSBzb3VyY2UgcmVtb3ZhbCB3aXRoIHRoZSBvdmVycmlkZSBzZXR0aW5nLiBU
aGF0IGtlcHQgdGhlCm1hcmtlciBhbmQgc3RpbGwgcmVtb3ZlZCBib3RoIG1hbmFnZWQgZGlyZWN0
b3JpZXMgZm9yIExpbnV4IDYuNi4xNjYuCgogICAgJChpZiAkKCQoUEtHKV9PVkVSUklERV9TUkNE
SVIpLCwkKGlmICQoZmlsdGVyICQoU1JDX0RJUikvJSwkKCQoUEtHKV9TUkNESVIpKSxybSAtUmYg
JCgkKFBLRylfU1JDRElSKSkpCgpUaGlzIGNvdmVycyBwYWNrYWdlIGRpcmNsZWFuLiBJIGFsc28g
dGVzdGVkIHRvcC1sZXZlbCBjbGVhbi4gSXQgcmVtb3ZlZApvdXRwdXQvc291cmNlIGV2ZW4gd2l0
aCB0aGUgcGFja2FnZSBndWFyZC4gV2Ugc2hvdWxkIHdhcm4gdXNlcnMgdG8ga2VlcApvdmVycmlk
ZXMgb3V0c2lkZSBtYW5hZ2VkIG91dHB1dCBkaXJlY3Rvcmllcy4KCk9uIDA2LzIzIChsaW51eC9l
eHRlbnNpb25zOiBwb2ludCB0byBwcm9wZXIgX1NSQ0RJUiBhbmQgQEQpCgo+ICsJCS0tbGludXg9
JChARCkgXAoKSSBkcm9wcGVkIHRoZSBSVEFJIGh1bmsgb24gbWFzdGVyIHNpbmNlIDZkZjQ4MzY1
NjAgcmVtb3ZlZCB0aGUKZXh0ZW5zaW9uLiBXaXRoIFhlbm9tYWkgZW5hYmxlZCBJIGNoZWNrZWQg
dGhlIHByZS1wYXRjaCBob29rIGFuZApleHBhbmRlZCBpdCBpbiB0aGUgc291cmNlIHN0YW1wIGRp
cmVjdG9yeS4gVGhlIHNjcmlwdCBub3cgZ2V0cwotLWxpbnV4PeKApi9zb3VyY2UvbGludXgtNi42
LjE2Ni4gSSBoYXZlbid0IHJ1biB0aGUgQWRlb3MgcGF0Y2ggaXRzZWxmLgoKT24gMDcvMjMgKGxp
bnV4L2xpbnV4OiBMSU5VWF9WRVJTSU9OX1BST0JFRCBzaG91bGQgcnVuIGZyb20gYnVpbGQgZGly
ZWN0b3J5KQoKPiArTElOVVhfVkVSU0lPTl9QUk9CRUQgPSBgTUFLRUZMQUdTPSckKGZpbHRlci1v
dXQgdywkKE1BS0VGTEFHUykpJyAkKEJSMl9NQUtFKSAkKExJTlVYX01BS0VfRkxBR1MpIC1DICQo
TElOVVhfQlVJTERESVIpIC0tbm8tcHJpbnQtZGlyZWN0b3J5IC1zIGtlcm5lbHJlbGVhc2UgMj4v
ZGV2L251bGxgCgpBZnRlciBidWlsZGluZyA2LjYuMTY2IG91dCBvZiB0cmVlLCBJIHJhbiBtYWtl
IC1zIGtlcm5lbHJlbGVhc2UgaW4gdGhlCmJ1aWxkIGRpcmVjdG9yeSBhbmQgZ290IDYuNi4xNjYu
IFRoZSBrZXJuZWwgYWxzbyBib290ZWQgdG8gYSBzbWFsbCBpbml0CmluIFFFTVUuIFNpbmNlIExJ
TlVYX0RJUiBhbmQgTElOVVhfQlVJTERESVIgc3RpbGwgZXhwYW5kIHRvIHRoZSBzYW1lCmRpcmVj
dG9yeSBoZXJlLCBJJ2QgZGVzY3JpYmUgdGhpcyBhcyBtYWtpbmcgdGhlIGludGVuZGVkIGRpcmVj
dG9yeQpleHBsaWNpdC4KCkJlc3QgcmVnYXJkcywKR2l1bGlvCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRy
b290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlz
dGluZm8vYnVpbGRyb290Cg==
