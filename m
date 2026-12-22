Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D6D606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=s6V1ZI4G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EUtPMXIo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B8FB60AC0;
	Tue, 22 Dec 2026 18:44:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lhzF0DychAWY; Tue, 22 Dec 2026 18:44:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A07CC60A93
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965075;
	b=nCJUQbPfxlIY3Hdp7vxCHeGmI4H2GkNSFneI8DCTKAz5PsnIRnRE0VwFN2wuZjjR26jy
	 L3c2mlI5/thRaIBSIwZY3lsldxK3wa9M7Yt5AGPP4LxzrWaFM3bMJ0cFN4/oaM9XAF4X+
	 hNflEBvidQwEJTyWb8KJ08NKkw8aEh2TEj8smzfo26N8bvLwF9iZK7+h0d2AN56zQ4ipi
	 AA/hJuGawaTyv8Ai+8aEO01Qwn2J5VrmfnY43NoqZ6AIv4S6RiKazTLUUeuEJMOnrVx2q
	 sdDhw5ez9WRS5c+DEpfc6MI9GuSgEWzYIlZDNoZH1iiY3kL8DR4f09x3fhxQ6MLlAzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965075;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=B3TLSFqomPm9fXItLchz+4N/jYaZ7EYyEoArNj5iTVg=;
	b=IqJg6w5Zy1wUl9NQGOK/mt5J/Duqrg77s45Htj8+9oiAN1gtRWsRUDG+nGZkqqgvS+uv
	 3LvwTWzS45hiYjrwggQxDamMDyZotv3bN5HX0/E1jIwBsfVvRgKIs1ziuiM6skO/w6FCW
	 BawabZUW6TxGYuNjGaJdsDhSwXrpXTQlc5tB2Dl32iOQKnX0X4dDHCtmdaLxzyRRSHiEP
	 8I6CA3N34OcVz//dqnB/dpPtR4B7xN1z+HQDnMET9T2AHOjhRGmM9Y9agPkEG6/hZ7MXB
	 yAxLB5QKFzAcqQyxl2FMs6ynl4V/pmEdW+HRzxTdQlLsVyL0UewD6WYAiHhC+5RQocw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965075;
	bh=B3TLSFqomPm9fXItLchz+4N/jYaZ7EYyEoArNj5iTVg=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s6V1ZI4GL2apYF4O8jEoXWGhrfjiWKahB/QZ1ND2bJ22fRWMhe+CkU5BZe/oQ51sa
	 rooDCpRQykB/zeohpc23X2CzX/PjZeS3rjan+Cs2/1trfZM/RWd7MwxykLYWh39bsw
	 g/puFJBAm05jlr9AwYI1gxhtLCgTvhJWVdY0MN8nxQzKVmSSP3uEkUIC/9DeDjOWIk
	 4zvIsw52RCCg2mgt0gFZ+NorldZz7VHsg37upii0W+N1C8oINCtSgWZAuKJgwJvHk8
	 JBLTBEmjSyIitCm2qVXcblZPdrsz54ahrXpdpDRxXBdfaw0bqrNvsOovZiXZLNcE+L
	 XcKFhSaHpNM4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A07CC60A93;
	Tue, 22 Dec 2026 18:44:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D1502105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:44:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B044680E95
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:44:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K90XWTGE4QcA for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:44:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 44DE780E78
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.72
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.72;
 helo=smtpcmd0872.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=EUtPMXIo
Received: from smtpcmd0872.aruba.it (smtpcmd0872.aruba.it [62.149.156.72])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 44DE780E78
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:44:32 +0000 (UTC)
Received: from [192.168.1.4] ([87.2.175.133]) by Aruba SMTP with ESMTPSA
 id g4qcxAZPy83fQg4qcxTYfx; Tue, 22 Dec 2026 19:44:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965070; bh=CGIQ8lJwtoPl6nBffSliVSo04FZ42g3zjGKd39mydIo=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=EUtPMXIosnqo/4/SdcrH7lyxHNFg64ukWzcuu8jwDKFlEVcCIh68M07D5H8I709xI
 jm0AUDfJ7kDGkq3DrErTduICdZMe5W7sKf8AnPDT8gadAb9foHa0CSV40jPAYGr1CJ
 K8vj34sTsL8GbtNtirfNzLAP3SoLs14XQldR4+HUh7f2bBx7vli6i+NFUu3n8r1r2m
 eJTI5/5BVtFWN0xPzZ57igBIz4Gs/RrMVvZeYtp09DLUQpCVVAFKZ/qVXBUU6uagRm
 8KNWk0eGHfPzbpUCUyJJsjtEuFFQGkpII0R2Ox4OEq2R1sXybvz4dNuHkGLU08OgzJ
 /ZK1TU+8BGaEw==
Message-ID: <1c637968-4509-4a29-b070-7c31fdc522ea@benettiengineering.com>
Date: Tue, 22 Dec 2026 19:44:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Janne Heikkinen <janne.m.heikkinen@gmail.com>
Cc: buildroot@buildroot.org
References: <20261222112648.51769-1-janne.m.heikkinen@gmail.com>
 <179796083024.785364.8010967747370298705@benettiengineering.com>
 <CAMEJZcEmuTWOqnhaqm1YQ_uyDzds4iT9ksqfLqcAxAKvra9grg@mail.gmail.com>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <CAMEJZcEmuTWOqnhaqm1YQ_uyDzds4iT9ksqfLqcAxAKvra9grg@mail.gmail.com>
X-CMAE-Envelope: MS4xfKVKM+STeibaPV6GTK89zYtgSQam0CZRa8bWKDO5zNnc5bDGkE9t6K08xT6phb/dRp7zGLVnJPSo6euF2nZ0+3haa8K42zyWetEU8/4sf3NIsv/fZuQf
 JYQUJB85jjQVGYImzAYVYcsgKFgme+kM7L+zpwSP/mtZ13qRSgukyKaWcAL7ZwgMtRiWhRgJKo2Vu/csJSglxUZDtZP2gTHnZ6LYVYh73MQkno7abCxLlvcg
 NUWOYOsb83oDxJvYk7HOow==
Subject: Re: [Buildroot] [PATCH 1/1] Add ne10 fork which is maintaned for
 Buildroot
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmFubmUsCgpwbGVhc2UgdXNlIG9ubHkgcGxhaW4gdGV4dCwgbm90IEhUTUwgb25lLAoKT24g
MTIvMjIvMjYgMTk6MzYsIEphbm5lIEhlaWtraW5lbiB3cm90ZToKPiBPbiBUdWUsIERlYyAyMiwg
MjAyNiBhdCA3OjM04oCvUE0gR2l1bGlvIEJlbmV0dGkgCj4gPGdpdWxpby5iZW5ldHRpQGJlbmV0
dGllbmdpbmVlcmluZy5jb20gCj4gPG1haWx0bzpnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5naW5l
ZXJpbmcuY29tPj4gd3JvdGU6Cj4gCj4gCj4gICAgIFdpdGggdGhvc2UgdGhyZWUgZml4ZXMsIG5l
MTAgMS4yLjEtYnIxIGJ1aWx0IHN1Y2Nlc3NmdWxseSB3aXRoIHRoZQo+ICAgICBCb290bGluIEFB
cmNoNjQgZ2xpYmMgdG9vbGNoYWluLgo+IAo+IAo+IEkgZml4ZWQgdGhvc2UgdGhyZWUgdGhpbmdz
IGFuZCBzZW50IG5ldyBwYXRjaCBzZXQgdXNpbmcgZ2l0LgoKeWVzLCBpdCdzIGFscmVhZHkgb24g
cGF0Y2h3b3JrIDstKQoKPiAgICAgVGhlc2UgZ2xvYnMgYWxzbyBpbnN0YWxsZWQgbGliTkUxMF90
ZXN0LnNvIGFuZCBsaWJORTEwX3Rlc3Quc28uMTAgd2l0aAo+ICAgICBORTEwX0JVSUxEX1VOSVRf
VEVTVD1PRkYuIENvdWxkIHlvdSB1c2UgbGliTkUxMC5zbyogaW4gYm90aCBwbGFjZXM/IEkKPiAg
ICAgdmVyaWZpZWQgaW4gYSBjbGVhbiBidWlsZCB0aGF0IHRoaXMga2VlcHMgdGhlIHRlc3QgbGli
cmFyeSBvdXQgb2YKPiAgICAgc3RhZ2luZyBhbmQgdGFyZ2V0Lgo+IAo+IAo+IEkgaGF2ZSB0byBs
b29rIGludG8gdGhpcyBtb3JlIGNhcmVmdWxseSBsYXRlci4gTkUxMF9CVUlMRF9VTklUX1RFU1Q9
T04gCj4gYnVpbGRzIGFjdHVhbAo+IHVuaXQgdGVzdCBhcHBsaWNhdGlvbnMgd2hpY2ggYXJlIG5v
dCBhZGRlZCBhdXRvbWF0aWNhbGx5IHRvIHN0YWdpbmcgYW5kIAo+IHRhcmdldC4KCkRvIHdlIG5l
ZWQgdGhvc2UgdGVzdCBhcHBsaWNhdGlvbnM/IFRoaXMgd2FzIG5vdCBjbGVhciB0byBtZS4KCkdp
dWxpbwoKPiBCUiwKPiAKPiBKYW5uZSBIZWlra2lubmUKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290
QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGlu
Zm8vYnVpbGRyb290Cg==
