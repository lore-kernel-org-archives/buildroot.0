Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2AA606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DczXAuoz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KnnFoqQQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69A05606AE;
	Sat, 12 Dec 2026 15:32:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y6ZPxBE5M2Jn; Sat, 12 Dec 2026 15:32:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 731AF606B3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797089560;
	b=mDpNXW2Hy/dEjfdtaGaNgayCAXRL3AL0ozmM/BQbIe0PvPCOu0zK5KvuEU+t44zCVrbS
	 zEOe8R1raDqN6Mj+TQ5rr83pXjBSQMpJVd+XU5GUIJpVRnQhJYScp5zj0G3ZukLLGMZdo
	 pLbR4ouKG+t1O1pYlusTAE+yMb1fVXF2W6AvIPK6cX3lPRp9Xl9QERPHiP10gsjN2Stjg
	 BKsukqrB+K+g5z0LrEEdF/DaQ1hDf6bYdazfnyvYvHAT0L02UeInXIptvOm2AS5umwCJH
	 UYldc59hB319obFm95n3G8uUq3M4Us8HOEv0jRk30wx4iQkfSAphNtJ0uyLpIw8fY0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797089560;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=D7lZE04DmE2mFqtkjpZRqBoPjeGHZKfXEGTnkFIN3Fs=;
	b=CiVmODxsKsjAQGgX72df9vd6et1WVPf6qm14JhrkPkzIwVvIK4Ft1Fub4iACxw/aLfHE
	 nZQpL9GqrE/tr8BtaKKV3IW6itDt3g2/sJiDadGMlqMSotsBkz1zvBXKp1XyFvlg9jqaW
	 QuRJl8YhJ+Ol0fKbmc68tEcXPp97VcwyrERecxJRQ8+7fxNGh65xWMc+oCe6En2GzLqxr
	 OMn6e/RMkh7VMzAVOHST1iE1H17X19eK6DVwuXSRCyQni3uAGXyFo4ZaI8FILE94ZwVFV
	 5IxtThWZ/qK7+kRPUhhGuT/yWAo8gHiUQNXVCZD2XygM52uWHovzqm3OT1kmRV3M0nw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797089560;
	bh=D7lZE04DmE2mFqtkjpZRqBoPjeGHZKfXEGTnkFIN3Fs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DczXAuozfqPhi6mPQjq9jf11Ku3nahRAdBL0Y24MSmVE5zDXN29ojkHAA2Vp91zRF
	 /vhIe2dUkeko26uFGUsC9H5cspfBu7/ueZhBH74CZplUMCgbAmJna4iWudXW/q2PpU
	 ZyiUHbto2yr8bkzcHNfFy1HkhCAjZPpaQ/woBhSHaFiBncrO18OZDTRgEXEGffkCGT
	 e7BpRydXMEXdllvUmqdTlT9tCDPsUzy4YCvoX7NdSTd3wV1tjWlpE3hdPUDvx0LSE9
	 3Ccfl+r4MwZRMWGB1I+D2KQVQIhq2pt1gVNX6bfmRIwbnBVlbfhli02cBOrta7xpRt
	 ESPZwlERpP2Gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 731AF606B3;
	Sat, 12 Dec 2026 15:32:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BE44F325
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A386C812DC
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t39-Y1NO8MlV for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:32:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8C64581121
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.164
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.164;
 helo=smtpdh20-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=KnnFoqQQ
Received: from smtpdh20-1.aruba.it (smtpdh20-1.aruba.it [62.149.155.164])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8C64581121
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:36 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cP5NxoRmqPJBKcP5Nxbn6h; Sat, 12 Dec 2026 16:32:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797089554; bh=/0QwwwLIQZnQVJa1D7teZxydQdizPAL3N/wsiGlL3I0=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=KnnFoqQQYrB01ZL2il/ijBoBx0as2N0U+GQ9TtKNKyk9/GHkzjgpVjl52JvUY1qZ9
 /Q7ukPXKoLurwBtvKp34HGDR3DrxP3C/kuqnjT3hGOjftA1pRPUiyltDXuiPS/amSb
 LIW7cUqIioZZDCwfTwJXcwSmAQMndUWo1LQY+g0EJ8RW8TVEcFiheFjSrUUFR2jAQB
 sU165cs8J/ZasjEv+myWnyTo/ky3u7U8aDR5/eK9qgi+NE/Ssdup2bGZ2iFelceOZ9
 fb1Q/Tl/hvsPAdxCzBG0DURcrAhIY2slnA9s/0+fPnb7yscIm+LHNkTDtVFtkvUojA
 EUAg5kAXS6ABg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Boian Bonev <bbonev@ipacct.com>
Cc: buildroot@buildroot.org,
	thomas.petazzoni@bootlin.com
Date: Sat, 12 Dec 2026 16:32:33 +0100
Message-ID: <20261212153233.1591455-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250202183943.1164-1-bbonev@ipacct.com>
References: <20250202183943.1164-1-bbonev@ipacct.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJFmYtJGeO7gERvWGaHLNCHYBqtMEoT9pJfRnOKrIWtNHg/PzlkBOZQYHGUlQK8xpxHYG0nJETVKuEH5Jrw0TB3XkcPSsyGJ9S/JRMRZC5ZZxVwVP/4L
 Fw18NgobMw0pSdremW1G4J7LNuESs61RFIkIcY+/niGV8CQEY3pe8aKm0bSQHvTAZOkwTdxYJxrkikxWpOAfuSVe3xfRA9q1wRpYLYED4IYTwrxt4WGiYANY
 R9jznJxAR5BwLGKbTf1HumA2ab2eXKyLBrdBE5CLnnKGBoP2jsPkh7dtxeqTzfPE
Subject: Re: [Buildroot] [PATCH] Add iotop-c package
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

Hi Boian,

On 02/02/25 19:39, Boian Bonev wrote:
> Subject: [PATCH] Add iotop-c package
> Reimplementation of iotop in C

Please use the usual subject format, "package/iotop-c: new package",
and expand the commit log a bit: what it is, and how it differs from
the existing python iotop package.

I build-tested it with utils/test-pkg (default toolchain set). 5 of 6
builds fail; only bootlin-x86-64-musl passes:

  bootlin-armv5-uclibc       FAILED (build)
  bootlin-armv7-glibc        FAILED (install)
  bootlin-armv7m-uclibc      FAILED (build)
  bootlin-x86-64-musl        OK
  br-arm-full-static         FAILED (install)
  bootlin-aarch64-glibc-old  FAILED (install)

On uClibc the build fails with:

  features.h:167:22: error: operator '<' has no left operand
    167 | # if _POSIX_C_SOURCE < 200809L

src/iotop.h and src/ucell.h do "#define _POSIX_C_SOURCE" with no value.
It must have a value, e.g. 200809L. Since you are the upstream author,
could you fix it there and either bump to a release with the fix or
carry the upstream commit as a patch?

> +define IOTOP_C_INSTALL_TARGET_CMDS
> +	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) DESTDIR="$(TARGET_DIR)" install
> +endef

This is what breaks all the other builds:

  make[1]: pkg-config: No such file or directory
  STRIP iotop
  strip: Unable to recognise the format of the input file `iotop'

The "install" target runs $(STRIP) on the binary. STRIP isn't passed
here, so it defaults to the host "strip", which can't handle a
cross-compiled binary. x86-64 only passes because the host strip
happens to understand x86-64 binaries. It also ignores BR2_STRIP_none
(debug builds). Please install the binary with $(INSTALL) -D -m 0755
directly, or pass STRIP=true and let Buildroot strip it.

The pkg-config line comes from the Makefile probing for ncursesw. Since
you hardcode NCLD, also pass NCCC= on the build step. Or add
host-pkgconf to the dependencies and drop the override.

The upstream Makefile also appends -flto=auto to CFLAGS, even when
CFLAGS comes from TARGET_CONFIGURE_OPTS. Please pass NO_FLTO=1 so the
build follows Buildroot's own BR2_ENABLE_LTO setting.

The binary is installed as /usr/sbin/iotop, and the existing python
iotop package also installs an "iotop" program. With both selected,
you end up with two different "iotop" on the target. Please either add
"depends on !BR2_PACKAGE_IOTOP" (with the reverse in iotop), or install
this one as iotop-c like Debian does.

iotop needs CONFIG_TASK_DELAY_ACCT, CONFIG_TASK_IO_ACCOUNTING,
CONFIG_TASKSTATS and CONFIG_VM_EVENT_COUNTERS in the kernel. Please add
an IOTOP_C_LINUX_CONFIG_FIXUPS block for them.

Please also add a DEVELOPERS entry for package/iotop-c/.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
