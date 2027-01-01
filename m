Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05025606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 21:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=s8QGnwhz;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=lDB361wj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C62F660639;
	Fri,  1 Jan 2027 21:50:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TnaiEwbV3meU; Fri,  1 Jan 2027 21:50:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EDEC66063F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798840253;
	b=M+R4g7269Lb7J3wj3OUDRCbRX5vCtFizSE4J6uL4WKxRFymNJhSwaHPA9tRl+bDrNSK4
	 HU5WPRIClteatmlAL/4sCiHhTIQGXJSmSH4tvADNbSjRiwfnVhe0CpVmgnosh0Blhynwk
	 zPEhLmQoIlsO4G283LWX0sfMOmC9awajBA+MBxmmEqEkGCbWdC9GLJynH7SI+wuqJ9Trl
	 EZJf5tDvNXe1Fk7+w0LPdmxlSn4352LVXaeUph3xkGXUPoqWnEGSvmPKUypV53MKPoXS4
	 lMPvsAyYgL3dyraMimUIw2yapJhKjBXDNb6/dGDNIfejwRPBfQH5AnGGnlIxD/Mkeiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798840253;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=CZAQV3Sn4nBUvLp0D80EuLwgGpJ9sbgAlhGo9Gh1D3o=;
	b=GczN4GWxZPP8J+QbSJKSgAbgidxE0kCcajpB/N8GFosoIr40aczveMCP59Pf1lkRu16U
	 M/vQb5qrDjBQw1SSknuXtd7UTsS4ocVZQrCOoYqLpWX3HP59gud8j6P8a3DZrmTJ9cOvR
	 c/Y8VRtwS8p4NPeCYZJTPiGzyAze2CLUoL3cxO9EaVPcklUoVa8h2bChg1wS9QVDhtwpK
	 OvA/cX0oybWraKpTP/88yLAVcuEU/9nUIRpnPiiWgHEtNsLlwNKYsm8qn9dcpyOOUiSBp
	 /dNIFaYH5qDcbhnYtmY5828vFfAMJUW5wjhJR2ng3JksKORadyc2Nb+BMAiGSGNGqTw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=lDB361wj;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798840253;
	bh=CZAQV3Sn4nBUvLp0D80EuLwgGpJ9sbgAlhGo9Gh1D3o=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s8QGnwhzRUljqmEUvTfiJ8plL/ggDH3mrxk1U+isRiqNeFqTLT2SWv8FefGSlZoQU
	 rW3IN3IsOqEOXyrbrrceQmeYdJP7+XZ5rdcecmFNpzq4USc0bkcJmipCyEFWOB7CE1
	 2tJMJv1nXi07CqKIOuLaap84wHQ3l9UOJFeMqpGytvNM5Z2gDWuqyIEoNVpoFsfj+g
	 ypdELwDUfmmAOyvTl+De5/nG6KQyF1ZhCLB8YUpzRjoqvDStTu/tlgVqA0vilSIaKi
	 DXGUhASZ7BCQxYeRYsFL3Ysi7xN4EdRMVqePdRtgQ04EIlf2ZLIeRdwYfxeVODfnfA
	 7POc/D5eUQNZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EDEC66063F;
	Fri,  1 Jan 2027 21:50:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6FA523C4
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 21:50:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 54C476063F
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 21:50:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hYzBb-JNc7ZJ for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 21:50:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2B45160639
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::132e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132e; helo=mail-dy1-x132e.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=lDB361wj
Received: from mail-dy1-x132e.google.com (mail-dy1-x132e.google.com
 [IPv6:2607:f8b0:4864:20::132e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2B45160639
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 21:50:49 +0000 (UTC)
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-33fb4680717so777883eec.1
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 13:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798840249; x=1799445049;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=blT9m1imOpYqEzXGF5J2usPFkgR7uALTUu89Tu0j5lo=;
 b=lDB361wjoWYqnUkmEn4JfgHvB5c5e9pZgkgsZDYxEkoxEbJfHmbsQijaB81WxFFQs9
 lrTbzR2faiMWexEzOmjrS681icWFxTnTYWUeKQRH8xG18bqc4NoHbaAgw7Iubgd00+/t
 FZDFF1LgfHtuEJFfCWoX0AHx5Sin7H8ZO/Zb8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798840249; x=1799445049;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=blT9m1imOpYqEzXGF5J2usPFkgR7uALTUu89Tu0j5lo=;
 b=VsBtDxNduG5alrYY8BGDqI0oRNJnlcG+z4FhRYf5DLbHLl2oERVeZvB/leKBvP8JBT
 faopCSa4eA65OYl8t7EiINgAuA4pxgTGAL/REw1/3ptmWOdNfIjaPKPDjtH0krarmv4J
 3WXFALsEkxdnNVB8eCao+SquV992JwSfPoqC0V9snfp3NqDzkbvkPJMbi2hAVvCd9tmR
 XgW8ppiWQHqvOl9Qp8dM+FuoL10yFrrmaK46KOahp6ey/FAWwadfoC/fbQpuwD155WUw
 t0CofJqCDUJMtsLUhDWFluYX7Z3atHNHFBJMm9aO3GdBCcfuUl+y9cPxRS3+//vttnFw
 sTKA==
X-Gm-Message-State: AB4q+uFwYXuLWOB64lof/aZb6E0KboBLC/B8Luxa3pakG6kVh+tNNfRG
 +Od4nh0EGu8vNjpvDDJKoAegpVo0QiWQU6c4Df6in4QXoHgk568PmhGeeT4wHbtNMAn7W/Pxfmg
 Y5w0rYDL7Rg3vksI4zEjVckqgUeQHD3Um55yDkoLk5Hf1n22nB0XSe7+xdw==
X-Gm-Gg: AZFdTZczLRh5e7VMKFnp/j8e2pfEoBIK6B3cly5ORa/9Xj8+dHkVPhrdB4LMNHvTa5H
 J/BSAaVQQaeSXbF8z1/Dhhr9FtrbrNDGXXGBFDYR5U7i/2S94Xk10nYm/jWI0qDPpmgVMuhAjxT
 cwYSkuaK9yFvHId/4iXxbOoEoPDFfZecfcBTam5SxNmM6tX1vSIA8cETIZbJiG/5TOy2xPH1asQ
 /adWfD4N8u1qosY7o1BsajqkQw3XN4vJ2QZO+w0bKr8CoYbKXQQslkQh7LzgZho+MLIik3AYiZP
 s+xow39hN9n34X4lYXXB9sYfA90iLHKz7UmVPkRwaKIk8D1OFBmMu4YYMFdWmoj8AaT+s5gniJh
 OPKmBG2/DjGShdzUJXyUKPKbyPURVqi/TNxQzIIPyF5Tv/dBkEIbOIQo98xWZgsT1IyIpuBhgeu
 i8p1z+7mNbfi8m
X-Received: by 2002:a05:7300:1150:20b0:38d:1c2:d950 with SMTP id
 5a478bee46e88-38d01c2dacamr32329696eec.31.1798840248740; Fri, 01 Jan 2027
 13:50:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230124832.885341-1-michael@amarulasolutions.com>
 <20261230124832.885341-3-michael@amarulasolutions.com>
 <azZHYL8jFj170ueH@windsurf>
 <CAOf5uw=C4Se-_aeg+ydsEov2ji+ABLsJAHsS3sHgU57qci11JQ@mail.gmail.com>
 <azZM5HVLnoPUBqYe@windsurf>
In-Reply-To: <azZM5HVLnoPUBqYe@windsurf>
From: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Date: Fri, 1 Jan 2027 22:50:36 +0100
X-Gm-Features: Aa3M54r70f-ZAuPztv0KgsoR8WIo92roCHtAqF4t5KoUps2efB7-GM12D2lTi80
Message-ID: <CAOf5uwmX1u84ScCHsx2+t19QOPfAHq5M6m2oTjo4Zny0LQcZMQ@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com, 
 giulio.benetti@benettiengineering.com
Subject: Re: [Buildroot] [PATCH v3 02/29] sstate-cache: add deterministic
 package state signature script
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVGhvbWFzCgpTb3JyeSBJIHdhcyBidXN5LCBJIGhhdmUgcHVzaGVkIGEgbmV3IHNlcmllcyBp
biBnaXRodWIuCgoKT24gVGh1LCBEZWMgMzEsIDIwMjYgYXQgMTo0MOKAr1BNIFRob21hcyBQZXRh
enpvbmkKPHRob21hcy5wZXRhenpvbmlAYm9vdGxpbi5jb20+IHdyb3RlOgo+Cj4gT24gVGh1LCBE
ZWMgMzEsIDIwMjYgYXQgMDE6MzM6MzhQTSArMDEwMCwgTWljaGFlbCBOYXp6YXJlbm8gVHJpbWFy
Y2hpIHdyb3RlOgo+Cj4gPiBZZXMgeW91IGFyZSBjb3JyZWN0LCBpdCBpcyB3cm9uZywgSSdtIGNy
ZWF0ZSBhIHRlc3QgYW5kIGZpeCBpdAo+Cj4gU2hvdWxkIHdlIGp1c3QgaGFzaCBhbGwgdGhlIG1h
a2UgdmFyaWFibGVzIHRoYXQgc3RhcnQgd2l0aCB0aGUgcGFja2FnZQo+IG5hbWUsIGkuZSBDVVBT
X0ZJTFRFUlNfKiA/IE5vdCBzdXJlIGhvdyBmZWFzaWJsZSB0aGlzIGlzLgo+CgpJIGltcGxlbWVu
dGVkIGl0IGJ5IGR1bXBpbmcgYWxsIGV4cGFuZGVkIDxQS0c+XyogdmFyaWFibGVzIGZyb20KLlZB
UklBQkxFUyBkdXJpbmcgdGhlIHNzdGF0ZSBjaGVjayBhbmQgaGFzaGluZyB0aGVtIGluCmNvbXB1
dGUtaGFzaC5zaC4gT3V0cHV0IHBhdGhzIGFuZCBNYWtlIGpvYnNlcnZlciB0b2tlbnMgYXJlCmNh
bm9uaWNhbGl6ZWQsIGFuZCB0aGUgcmVjaXBlLXJlZmVyZW5jZWQgQlIyXyogc2NhbiByZW1haW5z
IGFzIGEKZmFsbGJhY2suIFVuaXQgdGVzdHMgY292ZXIgdGhlCkNVUFNfRklMVEVSU19DT05GX09Q
VFMvQlIyX1BBQ0tBR0VfR0hPU1RTQ1JJUFQgY2FzZSBhbmQKb3V0cHV0LXBhdGgvam9ic2VydmVy
IGluZGVwZW5kZW5jZS4KCk1pY2hhZWwKCj4gVGhvbWFzCj4gLS0KPiBUaG9tYXMgUGV0YXp6b25p
LCBjby1vd25lciBhbmQgQ0VPLCBCb290bGluCj4gRW1iZWRkZWQgTGludXggYW5kIEtlcm5lbCBl
bmdpbmVlcmluZyBhbmQgdHJhaW5pbmcKPiBodHRwczovL2Jvb3RsaW4uY29tCgoKCi0tCk1pY2hh
ZWwgTmF6emFyZW5vIFRyaW1hcmNoaQpDby1Gb3VuZGVyICYgQ2hpZWYgRXhlY3V0aXZlIE9mZmlj
ZXIKTS4gKzM5IDM0NyA5MTMgMjE3MAptaWNoYWVsQGFtYXJ1bGFzb2x1dGlvbnMuY29tCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KCkFtYXJ1bGEgU29sdXRpb25zIEJWCkpvb3Ag
R2Vlc2lua3dlZyAxMjUsIDExMTQgQUIsIEFtc3RlcmRhbSwgTkwKVC4gKzMxICgwKTg1IDExMSA5
MTcyCmluZm9AYW1hcnVsYXNvbHV0aW9ucy5jb20Kd3d3LmFtYXJ1bGFzb2x1dGlvbnMuY29tCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBt
YWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJv
b3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
