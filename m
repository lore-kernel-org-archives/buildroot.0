Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D50606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=r8j3hQYB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ROegL18Y
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D4E876078F;
	Tue, 22 Dec 2026 22:53:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mPBoWNveAIWr; Tue, 22 Dec 2026 22:53:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EA76360A9B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980027;
	b=jfqD1nW5Xx4RWKDFPb8Kmbw6jcRkG3s10qjpEvHfPHJEtbUvuSZLVAjYpX747qxCNxwS
	 cckWoUy61TZ5jDvsC5qc69SFhXa9NrFOhAFvzQMh4wW/zHy2RO4c7/cZinqOLl/Z6HSsU
	 aTpAoIN5OYmHkKvJYw1lMn3WFmeUy8iqr1HxeG9f6e33BvLCSsHVu7mfTpmlmC9Y6Wzup
	 DZ+XTRJfnzlcPupOCwkLpIMHhzKbhesCLOaqvqIfok2AVtBaN+C6g1kY3DIkgaWVCLDnT
	 3ubNxLieEBpLun+6eWAbz/Lxiem7ihby//qG+LFW3j/kTuXjeLAggV+OadZzkDjprCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980027;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=wU82zFbp4muQHW4iB2sOA1U8uZMh+4j6R++Jdmuf+Gw=;
	b=XKnvP/+yyKzUf9GVcuvcoOcfc4gVDMKtiMVfbMTaNg6n+AYlrA7dj9282qsxKJ1dhnKS
	 +WKrESGrDN6DmBBDEY7V0YQzGHwTCrwFMiYWIWGBxyuZzYnD1O4ukiyBtfAmo7k3zzAxJ
	 4Mp5IPsyE/qI9DOetWXpZa3KE2uk6r9km4V94Ez46TkPj6gY6Ds2K13cBXbzJGE+MP8pD
	 mG1jnHRazwdtS7fYW/EdL7N+OxWyV7qhgcZ44hqWv6ERvdKJwQf3Ipx552xiICtMpWTSl
	 R8L6xlZ9Neko0p/KkM0HzNQE6NelOtDDqkVy+hSZq/ch4P3qKFxc/nkTUcoRtonbIFA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ROegL18Y;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980027;
	bh=wU82zFbp4muQHW4iB2sOA1U8uZMh+4j6R++Jdmuf+Gw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r8j3hQYBOTzW7KlusmfY2YDLlKMcFVhJ0kGSFIqkOIBPpyaNZk00c+Z8ikyOtrkBS
	 Qy52n9mNaFD1zM6V+tLVSJBGLpc5p/JYpZXbv8xJcitLMxdZob6YLgU/+MbwXxwpaA
	 5gYtNJJ8HumSIYD1ALKXc/rk6wbTu1lk/1XGPUATiCkA35iifFgxlnE0cRmgJt9I2x
	 DBj72DROGkHE9SZOgbGYRuwldcAIHO2N11KaLkCe6HlW9WK52BMdZk4AyJl7eQ2Mdk
	 4XnimAzQJ0mW87b0/asNtu9MhvKq5yNOtKD2zPcrGm1lU2WcuNK0dNobNoKSoHp6G6
	 zlswgG9JYBu2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA76360A9B;
	Tue, 22 Dec 2026 22:53:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 744AA30A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 718DC60A9D
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QzUBvwZxEt3R for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:53:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B1B9D60AE4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ROegL18Y
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B1B9D60AE4
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:43 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8jnxSCuOW4Wdg8jnxf52N; Tue, 22 Dec 2026 23:53:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980023; bh=1jRdpNiH4t43n38zz0U3L47FprPVbJeu9sw/U2BeAaE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ROegL18YX+GjmoefFajuevVYfWZvgEUXVnlQvHJlm7QGvBfXDDoIG7i1NIoMqbCzG
 JLewmVHMBVgtZq5GwniScLsKX5sddktFKRBRY+iqBGExTVPjGad3rZn6VJBSlqJS/3
 1GANy06YiWKh85lNExSdoiGGp45Un5Kgi8u3OLPg3vp7FfF9PBWxVK0JnEmKi++5eM
 RAY7KtRwvdiBB8Xz/mdbyQuCU33QS+CDF+Z++KrOVCm2kH5ukrttQj7n3IaARoREoM
 bYukovOwMz2+Y+UndOqbRLO4a+72TQ4xB8utUGqZ7dN0ilakfp3NsgCctZHHzIqreB
 IpgM/ViVCjSuw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Adrian Perez de Castro <aperez@igalia.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 23:53:43 +0100
Message-ID: <20261222225343.1490815-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260302095827.3021239-1-aperez@igalia.com>
References: <20260302095827.3021239-1-aperez@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGxGSJYjsTWIMIVz8rcLhOedtmg5bPxD8KJuLw0SZJRJ3VRTAzeshHQ1Oboq2M5Ja5SWGzd+H9UzbF09Et2ZaJxhEnRU1mljDeZJPVFwFnwCeV5lmGRC
 3tunbxSc1RaXK2tbvNbU9DrDlVLhxuhrF7dYubNB/p7MI/9N4VWoNmoAZP90F4tI+QXhoSX0vRUMnn40UACAwyhaHr1GU3e5fGwwcUkpRvBZnVLGgnIY2YhR
 tvyyyd/ulftVFbXJJYHfru+3JbcX8Mcisz/o1oybA6SqkCmuihAkU4hVnqelkqfcWz8hHIE/xkwS6wH1Ouj4mw==
Subject: Re: [Buildroot] [PATCH] package/webkitgtk: use Skia on
 little-endian targets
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Adrian,

On 02/03/2026, Adrian Perez de Castro wrote:
> WebKitGTK has included a bundled copy of Skia since version 2.46.0, and
> it has been the default for little-endian targets. Moreover, upstream
> development focus is on the Skia renderer and Cairo will be eventually
> abandoned. In preparation for that, introduce a switch to enable Skia
> usage in little-endian targets.

I've built webkitgtk 2.52.4 with this patch applied on master 033496e3b6
for x86-64 glibc (bootlin toolchain, libgtk3, mesa3d softpipe, wayland)
and it builds fine: CMakeCache.txt has USE_SKIA=ON (plus
USE_SKIA_ENCODERS and USE_SKIA_OPENTYPE_SVG), and
libwebkit2gtk-4.1.so links libfreetype.so.6 and libfontconfig.so.1.
Note that the build needs a lot of memory: with 8 jobs it was
OOM-killed twice, with 3 jobs it completed.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

The .mk part matches what Source/cmake/OptionsGTK.cmake does by
default (USE_SKIA ON when CMAKE_CXX_BYTE_ORDER is LITTLE_ENDIAN), and
-DUSE_SKIA=OFF stays for aarch64_be and armeb, which
BR2_PACKAGE_WEBKITGTK_ARCH_SUPPORTS allows. A few remarks:

> +	select BR2_PACKAGE_FONTCONFIG if BR2_ENDIAN = "LITTLE" # libgtk3, libgtk4
> +	select BR2_PACKAGE_FREETYPE if BR2_ENDIAN = "LITTLE" # libgtk3, libgtk4

In Buildroot a "# foo" comment after a select usually means "needed
by foo", i.e. we are propagating a dependency of foo. Here they are
direct dependencies of webkitgtk itself (for Skia), and the
libgtk3/libgtk4 comment refers to the fact that gtk already pulls them
in, which reads the other way around. I'd write "# skia" instead.

> +# Using Skia needs freetype+fontconfig as dependencies,
> +# but those are already pulled in by libgtk{3,4}
> +ifeq ($(BR2_ENDIAN),"BIG")
> +WEBKITGTK_CONF_OPTS += -DUSE_SKIA=OFF
> +else
> +WEBKITGTK_CONF_OPTS += -DUSE_SKIA=ON
> +endif

Since they are direct dependencies now, I'd also add them to
WEBKITGTK_DEPENDENCIES in the Skia branch instead of relying on gtk
pulling them in:

  WEBKITGTK_CONF_OPTS += -DUSE_SKIA=ON
  WEBKITGTK_DEPENDENCIES += fontconfig freetype

Also, the commit log says "introduce a switch", but there is no
switch: Skia is always used on little-endian. Please reword it.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
