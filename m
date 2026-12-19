Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABB6606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oy/4H4Wk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IcEP97yj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2364D41179;
	Sat, 19 Dec 2026 10:26:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JdAM6QtHZ32Y; Sat, 19 Dec 2026 10:26:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0B923411D5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797675996;
	b=kuD11NmAHQJTZhNdWVo5F215Lh7VGggeHf4XHYAr9beEDTcv8/yKhps1P8krggXVCIZ3
	 UWmp3u+6KiYADKh7IZ+AR487xxFh0xIC8QAhk67OuTdv6/mpaBpmmBw4iKUQWmqmx5WH9
	 arCFEtyyzRgwtpBfaucXhbrvxK3hytoG8Rik87q6r3JismxVxNxJFmDHpHb2dBud3XK1P
	 MnNCHGh3xerpi+xY6FczrYRLPd+mkA/b7lnEzRXL6O40KvfM7d9uH9Y6sYCvzjtM5NVrV
	 rXA4HVvN939WhKcfqKTQ6XQam7GLuH5z123Bo41vK9a2UUGZADMHYeSThGHmP6J15hA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797675996;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=0KtHg0ZgBslgweOkz7ASOV5BODZjX76JXRuHiwTjnzA=;
	b=BYWiw+fZpphGtNIVO6RTYRT+Jqlr0JEYTgnWy9u3Gxrz6ShDcBNVpSmHXENarHDay9dg
	 VgajATek7GHepNXXiRLHJyvigBFS74BaW8aXCtpk3lSR8GJ7hPstGwcB2lwFduPHxkVrJ
	 FdZevuoBbWwdj0jVvQsPKSKDCCtVj1M1Reenh+103wUfc+jS/pyAQ5l1MICf8LHLsDfql
	 BvjP5yfSVgwSrPiVilOYbYZlEQC96wzF8+izmfkxpNpek7+nbv02Fedow1kE8j39BxePe
	 /qE/2r18dfp5zGsxIGlIOPP6j7x52WhiB3pzvXwKAIaLJqzrFtpHEPGilN3z1xQ21rQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IcEP97yj;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797675996;
	bh=0KtHg0ZgBslgweOkz7ASOV5BODZjX76JXRuHiwTjnzA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oy/4H4WkwfQd2FY4q4PZUBexoFpT7GA7+eztwHl+SKQmRCROFdXahFch1G4hS1UHP
	 IXojfEQRDzEXyIOnpxK1gbADeNToSQ+mAkQYkPGj8R81naqwfNzz1RLiy7Wk+iJFF0
	 sJyDS02+LuW/bgimjla39/vIPye7L4XiGplgrnxJTa3ipHPLuNWCtQKL25x9P8rE74
	 1CCK1C2L/52dd3ZGwNTfbsnuFkElKv+5qsqtO1EcN3U2Wyo9IRo3vc1ffSvtv80rxx
	 N0VtlwIVB9ImrhLoyhkv2GAZGOrSnWyqtQ0nkIzijecj5rjVdKC2uaQPJ/ghM7WhH/
	 Ir6FnxizfKlcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0B923411D5;
	Sat, 19 Dec 2026 10:26:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 766201A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 659B740CCA
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UsVBr_cWqBjB for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:26:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1EFDA411C4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=IcEP97yj
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1EFDA411C4
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:32 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ere4xsfBXW4Wdere4xMs05; Sat, 19 Dec 2026 11:26:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797675992; bh=S2hkjcOXtlACDU4+vKg/rwIPSIcKB4Oos5wOWQNBN2o=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=IcEP97yjWgY5gayKy8d6WTT0GLa5EPpqz9gIkPHB6auTf+3dSWzTez8xzCo3XP83R
 DJRbUBYpFKO2U7XNLr9muLgvPck7rn1JhjbO4r0SeOmMe8VXjwluwR+3k28Pm6LIQY
 9M3DqMlixX/rRR1OwnxdqNN/yOSaCj1F6mzPhREphacr69PFGFyV3BNG/Bf394LINf
 xFtMa3JWmjO8BOFR3cDlgI/NAQ5KxBsfVWVDLeDWmT9ubKgVMWfhd3QTY6rHRPLZnU
 DNuP7+kPSCQ6LTuPXQDus1MxgPzLH6RDqPtCV2QokVMhYXWKTYKCbfIMUhFJ+NEV3r
 qAo3vb9UenUug==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Waldemar Brodkorb <wbx@openadk.org>
Cc: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 11:26:32 +0100
Message-ID: <20261219102632.365778-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <aY9Eu3230TANCBka@waldemar-brodkorb.de>
References: <aY9Eu3230TANCBka@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKCXtFZ89DI50PIUch7Qccidzu6Dfchptbt634L34azoKfXqreoO3NtfKpegvqr+ifocvFXCmX++Pj2CZgMwRGemybyPrXqKM39J1XXzq0SWbA1yPpc3
 sdptpdAAAAHmzs0IcLQkrcSzSbWafg3TH964Jmrw0qBTse+68MnX30mkqvlyJZeWlnE2SH1LpirTdH/pBb+7eWzy0ZeBBPkgbN4X6A9lL8oFr+E/hjkQ/g7b
 pkR/pwVsFrQiENNRhlP3GA==
Subject: Re: [Buildroot] [PATCH] package/libfm: enable udisks support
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Waldemar,

On 13/02/2026, Waldemar Brodkorb wrote:
> For pcmanfm volume management we need to enable udisks support
> in libfm.

> +ifeq ($(BR2_PACKAGE_UDISKS),y)
> +LIBFM_CONF_OPTS += --enable-udisks
> +LIBFM_DEPENDENCIES += udisks
> +else
> +LIBFM_CONF_OPTS += --disable-udisks
> +endif

this fails to build as soon as udisks is enabled. On current master
(7f6f6680ee), bootlin-armv7-glibc, eudev, Xorg + mesa (GLX),
BR2_PACKAGE_LIBFM=y, BR2_PACKAGE_UDISKS=y:

  checking for dbus-glib-1... no
  configure: error: Package requirements (dbus-glib-1) were not met:
  Package 'dbus-glib-1' not found
  make: *** [package/pkg-generic.mk:263: .../build/libfm-1.3.2/.stamp_configured] Error 1

libfm's --enable-udisks does not use libudisks2 at all, from
configure.ac:

  if test x"$enable_udisks" = x"yes"; then
      # turn on udisks support
      AC_DEFINE_UNQUOTED(USE_UDISKS, [1], [Enable UDisks support])
      # test for availability of dbus
      dbus_modules="dbus-glib-1"
      PKG_CHECK_MODULES(DBUS, [$dbus_modules])

so the build dependency is dbus-glib, which Buildroot doesn't have
anymore (removed by 1661298bbe), and udisks would only be a runtime dependency.

But even with dbus-glib available I don't think it can work: the code
in src/udisks/ talks to the old UDisks 1 D-Bus API:

  src/udisks/g-udisks-volume-monitor.c:
    dbus_g_proxy_new_for_name(self->con, "org.freedesktop.UDisks",
                              "/org/freedesktop/UDisks", "org.freedesktop.UDisks");

while our udisks package is udisks2 (2.12.1), which only provides
org.freedesktop.UDisks2. Upstream also marks this backend as
"experimental" and keeps it disabled by default.

As far as I understand, with udisks2 the volume management in
pcmanfm/libfm comes from the GIO volume monitor provided by gvfs, and
package/gvfs already enables it (-Dudisks2=true) when
BR2_PACKAGE_UDISKS=y. So I think the right way is to have gvfs +
udisks enabled at runtime (maybe documented in the pcmanfm help text
or selected there), and to pass --disable-udisks explicitly in
libfm.mk, which would be a good patch on its own.

Did you get volume management working in pcmanfm with this patch? If
yes, with which configuration?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
