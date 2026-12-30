Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AFD7606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Qw+cVpJ3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=K7BPfYQ5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE7CD80B7F;
	Wed, 30 Dec 2026 21:49:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Nhi74SBFj-P; Wed, 30 Dec 2026 21:49:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 87F6080B42
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667369;
	b=fYRDJeCMexqUOe5I2j3zpebcmAGpvfqiwHNsQYpxozvOdbvZ8Jzf8sskrWKBW1mqb24Z
	 u5yQAdi5Vq3j4nvHOGNrZ8lbvXBwEfLwkohBcWt5/Kf/FNV0D0qoZqVHbXNlbKv94IH7k
	 /pe3xKwOtpdEbaaccu8yV/fZv3jxGB9mnvLela5Q4NiFhT9vKGV8eD5YlI0v9mMxLQSZW
	 t1dYm8k31Z/cIS0zad7rAv/W41wzI9ipdTFX8A+b35K3ikOZpZ8zoUkjKIiI6StYmzPzI
	 kGqrVewxJ9QfkXvCXAgR9YL/MfSxh22EUK7rFu4A96+i2DoR3ZRSCeXAFO5Zt84bUaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667369;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=npqlKgrAsg/cWNNe0okD4gRIEObMu7UionwlGy2I064=;
	b=egGs1t2/AhJtPtdnemn1pcpHo4G1H041jOFTl+JDB7aoXIWYJaWVnmtEQQ8wCG1XUjJU
	 1ir+83w+MNPT/ULeDasxejfphA5xw+M0GpfXHftL9R6SsyOogZesDBc97LyyyFkE7JxTh
	 cSyRN6NkDvjqtS0rENMYLA3gtK23T5IjSi2ktNNrfgxMTdWawJIfcCFyLlogB01L4tlZk
	 5MfmsDIlNNHujTw1xbMcdnZ9N/GN6Esgz36wwaM1POYgoBQwcEvRW0gFzrfSS8RpbnyDl
	 CwEdqgwuFrzC4TJ4gnyu4znDYnb/L1zhSGdWPl91RQAR3NDEQLxqS3y7lLuK0Et284g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667369;
	bh=npqlKgrAsg/cWNNe0okD4gRIEObMu7UionwlGy2I064=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Qw+cVpJ32vUKgdHhrrboGJOhWQROn+n8lyn5tcv0saMSCMzGFDfepsF7dA/DbnHD5
	 nlt52j+WBbZFai7w6qgSdWVe3Ymzk64j2sRixxP6+z+oXmlP8iNfnBjzn+mVldiOvc
	 jM5RYYxtFw79pKTlRoDuk/dj0KHaMGP5KQo+0g9K2ZkX883onSexcqprmG7YXxthbl
	 HGtQS2UClOqncdMF/HrqGJvPFURvhpnUHCaZKzgYFcnqUi7bc9T7/bxThVYUHxLEu5
	 yyVvYjPRp0ScUAqw+53k8Y+hCo9KcXOmWfQGLm9ALCXvao01AvhVdgarMkgjfbEE/g
	 pwrrQwPXsA6UQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 87F6080B42;
	Wed, 30 Dec 2026 21:49:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 317041A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:49:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 175E84029F
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:49:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QPEA64fqoSP5 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:49:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 0987B4005B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::636"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=K7BPfYQ5
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com
 [IPv6:2a00:1450:4864:20::636])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0987B4005B
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:49:23 +0000 (UTC)
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c4d28f75d62so955633466b.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798667362; x=1799272162; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qR6VXk1C1MUBCwgKNLp76sNTQEUbvNcN3sdKhGaLgJI=;
 b=K7BPfYQ5COgz85j8E8Cprzna7KdXOHxNlUXETJhYY4VWfkupReH/NHrtpIPQfIvGOq
 vJgriDHixQczwYr7V5Ng8335WAV8+WQz2UybrqiketCnA8XwW3I0ScMNVMV/4TLLOEPx
 MU2BjlBodYoTmzdbEJE6QaqcZgg61fVsu4QOSxqE2cbkYmN5mdoT47svRwJYwQt2KD85
 6xmMgQhxwMs+0CBv6hgiwODc/HOobmjD1PLvaRLG8SZk4yWKqB8lKlIxrX9DO14aJlTg
 Qshr2eDEWn2SN3QK2J78xa+yD4NCVUAtbYVNiFla+DrlRgCkzeOxGVy8VI7HcrW05OSo
 ETMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667362; x=1799272162;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qR6VXk1C1MUBCwgKNLp76sNTQEUbvNcN3sdKhGaLgJI=;
 b=cOpg3HpIoR6uq2rnwne44MXyR7GiWHEEQTTgBshZe4HwwmlwPtyyk3puMVPpN+GrtO
 M1Ydc8txgKDc2X/5684B+kZ5AbTe0y/sGhSIEnGPYWx1pE8NOP/ckjrm5gEk4l2MrQiK
 6uITj7lKo3UFgFujrFFHh1jo/DdVpp3hS0yvOCntmt9nTJ+kIejc68eRvlak33PdWp1P
 jNNzyk+KHZ96km6cKHC4yxfUCtGgCACv3Aovzs+hOMRUamxu5FY0WQne2c88IhGSU5mu
 VZ00h5zdd9b6lUi3IuNJQqJI+nNDJrYTYfCfZrjKv8jgT6QQPZHFA0yJqBgdVGwvcQuy
 vFHA==
X-Gm-Message-State: AB4q+uFO7K9V5JFON+9OphC7iHWeaS/hnB4Xk9dPT9GZK4D0oMuczlJF
 xOCc6g3wDMlQ2k5uSVinxLsETUJkFFXxni1O05h5VhOepjjflnqUHX8E2jETYg==
X-Gm-Gg: AZFdTZfnEKwqvA8nCyAKENnLGfBf9Ffzx+3/Af4t79LrK0B0qUGealnh3HPn4079rjs
 l1fWLI1xorB+EkgDrqG5Wgyz89wYiQ634uPgravcDMttLzj/LkAMJ7gDGUam6mFh/SMKdkEc/F5
 XSZMevs3/O6PAnE1Gks2QqYFOgXCnOc69tBvUl3Na/javszVDwQr/2uFvFLVG4aCjDjffwc0cAA
 Hrd545/Nxpve454MrZO92ZYXOVKNC+H3lsD2c2rZWPIA1/xs423BLdsA2ldFkQ20Swn4XAxy4g2
 Kpw61vdtqxApnzTNMkMfYJ5pITGVXyF1/8RGs9Rp3ekoJyt5OdS0Ugr6fDcx+5a0LOwGIiZoN/W
 gzfZkCn+fJ6DIpHqNhw4WeUHUBY1NXYjsCSVZ8LlStSMe/3fcwNOpNwacQ/LOWd4hwWivHQF2In
 aR5fP2OENtqB5rQ8DLThnptkvkfkV9augMvcFiUxfHAlLBAChgHsgOhnqRBDHBi4z6/amD23RKD
 ChJI5CLpRmdUOotsGsANz4tX8yHxSgrOVGziPoyLaP9kBTPLoTyCr7JNgB49fjXMPY9sRXv7+dA
 03Rl0vGGRDhEwRwOJssWqxCTWjvMrh3XSGCnScN4SOWzS18LmFfpUh/gJNF/lnnnMuTPESADoCT
 ENO58GFJRbWzNPdmGkePomCmsyfI29w==
X-Received: by 2002:a17:907:7291:b0:c56:860a:47f4 with SMTP id
 a640c23a62f3a-c59ea5e304bmr1672633166b.6.1798667361411; 
 Wed, 30 Dec 2026 13:49:21 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca848sm998001766b.18.2026.12.30.13.49.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:49:20 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 22:49:20 +0100
Message-Id: <20261230214920.2645791-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <atfwG_AuFeMvY02v@waldemar-brodkorb.de>
References: <atfwG_AuFeMvY02v@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/pkcs11-provider: new package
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Waldemar,

On Wed, Oct 21, 2026 at 12:50 AM Waldemar Brodkorb <wbx@openadk.org> wrote:
>
> An OpenSSL 3.x provider to access Hardware and Software Tokens using the
> PKCS#11 Cryptographic Token Interface.

I built it for x86_64 (Bootlin glibc): the meson patch is needed, and
with it the provider loads fine with the target's openssl ("list
-providers" shows it active). A few issues, though:

> +config BR2_PACKAGE_PKCS11_PROVIDER
> +	bool "pkcs11-provider"
> +	select BR2_PACKAGE_OPENSSL

- With BR2_PACKAGE_LIBRESSL=y, configure fails, as libcrypto.pc has
  no modulesdir:

  meson.build:52:26: ERROR: Could not get pkg-config variable and no
  default provided for <PkgConfigDependency libcrypto: True ['>= 3.0.7']>

  So it needs "select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL".

- With BR2_STATIC_LIBS=y, linking pkcs11.so fails ("failed to set
  dynamic section sizes: bad value"). The provider is loaded with
  dlopen() anyway, so it needs "depends on !BR2_STATIC_LIBS".

- src/provider.c uses pthread mutexes/rwlocks unconditionally, so it
  needs "depends on BR2_TOOLCHAIN_HAS_THREADS".

Plus the matching comment. Something like:

config BR2_PACKAGE_PKCS11_PROVIDER
	bool "pkcs11-provider"
	depends on !BR2_STATIC_LIBS # loaded with dlopen()
	depends on BR2_TOOLCHAIN_HAS_THREADS
	select BR2_PACKAGE_OPENSSL
	select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL # OpenSSL 3 provider
	help
	  An OpenSSL 3.x provider to access hardware and software
	  tokens using the PKCS#11 Cryptographic Token Interface.

	  https://github.com/openssl-projects/pkcs11-provider

comment "pkcs11-provider needs a toolchain w/ dynamic library, threads"
	depends on BR2_STATIC_LIBS || !BR2_TOOLCHAIN_HAS_THREADS

> +	help
> +	  an OpenSSL 3.x provider to access Hardware and

check-package complains about the trailing whitespace here.

> +# Locally calculated
> +sha256 b8bbc30cfb7865603fff1dd0fb516cce90437d8ddb267e331cd89d6121960538  pkcs11-provider-1.3.0.tar.xz

This needs two spaces after "sha256", and the empty line at the end of
the hash file should go (check-package warns about both). The hashes
themselves match what I get.

> +PKCS11_PROVIDER_DEPENDENCIES = openssl

meson.build picks up p11-kit automatically and then uses its
proxy_module as the default PKCS#11 module. Without a dependency,
whether that happens depends on build order (in my first build p11-kit
was enabled but not found). So:

ifeq ($(BR2_PACKAGE_P11_KIT),y)
PKCS11_PROVIDER_DEPENDENCIES += p11-kit
endif

With p11-kit built first, DEFAULT_PKCS11_MODULE becomes
"/usr/lib/p11-kit-proxy.so", so no staging path leaks in.

With all of the above, check-package is clean, libressl configs switch
to OpenSSL, static configs drop the package, and the p11-kit build
passes.

Regards,
Yegor

(Drafted with Claude, reviewed and sent by me.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
