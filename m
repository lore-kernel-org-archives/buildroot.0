Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84075606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Rzp41Of5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=G1KBD8i4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 64DA660A9D;
	Tue, 22 Dec 2026 22:53:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k-cuZ39oRd4g; Tue, 22 Dec 2026 22:53:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3D3C360AAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980010;
	b=ekpRvgSWa/Whey/Gsv6K3PsqTIoF+TaEpv1cri9mih5r6Q5fOJ2PL7m17rkvX9KkRo5j
	 RA7V92i3nmi1T/DeuR3OcgSy8vFTd8OUmUULXF8jNRtEaqmf+Rx7/Ff1/jelGj8k+GOK5
	 1dk4C1wP1C0WJcjB34gmfvKiMaiNZOZbgF8rUeVbMGHSlKpO0TazZjsQhu4Yfv9x9VhIL
	 BP9gCQGDKCJ1CoqYYrnuDm5CsagTmMB3L1bwgzXVqgbYn1r12YJHz+HKM8DNLiEUjbUW8
	 xdvWsZioH/2WXoSQikiNqn14ehGzV+tdPh5SCufUEbal6Owq4PPrFY24758G8YIjEbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980010;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=TnrDN0sb+NEwYAdVEWCGhuynfE560eCzwoEKXpShGQs=;
	b=b01kPwflQNIJvYSOyAF/swl/UhlmVcUlLQafsptGCDNmtO+ac57iTKn8nDWklyP9oTb5
	 p53ZhrO3f+0SfzwKugjZWi9Xn8rUc6mA2ahimGsdl9nSqcFGZTW8bheknPJMLGvDTFNkb
	 8ApLKumMyfg1tQ8ewynPen6byQVDgJDYqcWvTa+ybwLpJAZf9cJdk7s80ld0Z1sMUSt3F
	 iGz+eFmp5y++p+QmliVlPp6CCurtLdWg1ydhKPhKxC2b6K2pkB3U3hQ8Wx3buWAIp+GsJ
	 iwBgci9Jm3PMkMC6g65jtVsQPm/usznFgG/xqJD6cG86uBgnoXU8vlk52GNh/h0PZcw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980010;
	bh=TnrDN0sb+NEwYAdVEWCGhuynfE560eCzwoEKXpShGQs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rzp41Of5Qea3YPwsujbFTrNUtirHmnIdq1Gz1CcfIsNMNWARUKL9IsSFyZIrvPSpw
	 cqcNAFfJdzw6c8RD9OSdkK45IQ/8SNEHr/vEG2ndth4ciBOttJTGBHDBsSdV7aVOl5
	 H5wjg8V87saqG8fXZoDPTuOYShR5AoSSjQJLEc9Q3BgU0GAsIq7le/J2BXls+1L00p
	 G3ocKqwvUU2HQjweLtXt7nzOGzoPFFnxEjWc4b0PyNJoEwBP+e+YQtfY0T89arj6Y8
	 8dk6I6i0Q+GP3Vbc6IELZHEjDbipBzVYbdHQSp6dz7J66tQauxEpDP4XOVgYDpHh3k
	 1MQhw5mukLzew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D3C360AAA;
	Tue, 22 Dec 2026 22:53:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 482AD30A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2E09B403F0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5WkXBdbm5S2k for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:53:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A515B403CE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=G1KBD8i4
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A515B403CE
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:26 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8jWxCnIL83fQg8jWxUOaj; Tue, 22 Dec 2026 23:53:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980006; bh=HTk+NrOCYRt8H9kYXPTFCzk3oO+D7bR/XEuhfJvjlrU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=G1KBD8i4d26PDdsyCk49CN6D/OVGMtmhKp5cFhn3VfHs9uWU0J3gAgw+TuwYe3P8n
 xl5i60nOaQNaZqm2K5R/QvrgseH57k2e2BcXI9fFg6tQ9V7EaIgSuCVsYc2Fxjx9Pm
 8KlMLAJELuMEw6isLJux5xCxTVruj7Jl46ZiJ8B6rNMrG5QsuSMrxD/xxpG1VG8jPC
 UsETwr0Tjl8m6kMKf+EWTmqnvyofhDzqOUJAW1pzGU0aPsycHFAgBghGv8UY1ihJm2
 A5FZ+BUHWTjpgsobPfeykR/jpKhOgQYw7OweU8pHat2b/LRc5a5NPNrSb8KEX0Rlte
 EEzYr73htgyqw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Jimmy Durand Wesolowski <jimmy.wesolowski@mobileye.com>
Cc: buildroot@buildroot.org,
	guenther.harrasser@mobileye.com
Date: Tue, 22 Dec 2026 23:53:26 +0100
Message-ID: <20261222225326.1490406-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260202142558.2681969-1-jimmy.wesolowski@mobileye.com>
References: <20260202142558.2681969-1-jimmy.wesolowski@mobileye.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFZyW9IlOUvDI5tIC4qYum3JRbPH89XWoSPjqSsarvvJVRGcR2DRWtPOR1JanTj33pIloJkTa4zmihTJHRzphQSxYEI9fDi0LI2dTpSPB/3u1h1Sam+a
 kneUJoLu0vGR/A5iCMowzBk1JFft7sUsKVL0LX8C0ZQvf7KZmkTQ3mHXz1dr51nyeqHIEMEMlwWtRT/iCogc7fH8sYGFs8xF/OQgbDLvoQ9SMSInZ4pRzKUl
 kbUmjq+nG2oClIo6110Wzx6trLF0TyucQTwZPQja+yyLntI2lIPqvaz7JwS67MEvaRKnglmXXn9Gtac4ViDO8Q==
Subject: Re: [Buildroot] [PATCH] pkg-kconfig: call "make defconfig" and
 "make all" the same way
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

Hi Jimmy,

On 02/02/2026, Jimmy Durand Wesolowski wrote:
> Since we changed the HOSTCC between the 2 builds, the kernel rebuilds
> all the host tools. On highly parallel builds, this can result in a
> very low probability race condition that another object that uses fixdep
> (through the "cmd_and_fixdep" definition) would use it while it is being
> recompiled, resulting in the error:
> scripts/basic/fixdep: Permission denied

I can reproduce the rebuild of the host tools, but your patch doesn't
change it for the kernel. On top of current master (033496e3b6),
bootlin-armv7-glibc, BR2_LINUX_KERNEL_LATEST_6_12 with the vexpress
defconfig, I've run "make linux-configure", then "make linux V=1" and
compared the mtime of scripts/basic/fixdep and scripts/kconfig/conf
after each step:

 - master: both rebuilt by "make linux", fixdep.c recompiled with
   HOSTCC="/usr/bin/gcc -O2 -isystem .../host/include ..."
 - with your patch: exactly the same

The reason is in linux/linux.mk:

  LINUX_KCONFIG_OPTS = $(LINUX_MAKE_FLAGS) HOSTCC="$(HOSTCC_NOCCACHE)"

so LINUX_MAKE_FLAGS is already passed to the kconfig steps, and its
HOSTCC is overridden on purpose right after it. The comment above
explains why: with HOSTCC from LINUX_MAKE_FLAGS, kconfig builds
against the host ncurses.h but links with $(HOST_DIR)/lib/libncurses.so.
Your patch adds $(LINUX_MAKE_FLAGS) once more before it, which
changes nothing since the last HOSTCC= on the command line wins.

So to get the same HOSTCC in both steps for the kernel you'd have to
touch LINUX_KCONFIG_OPTS, and then deal with the ncurses issue
described there (maybe it is gone with current kernels, but it needs
checking with menuconfig).

For the other kconfig packages: only linux and uclibc define a
_MAKE_FLAGS, and uclibc overrides HOSTCC in UCLIBC_KCONFIG_OPTS in the
same way, because host-ccache may not be built yet when the
configuration is applied (see the comment there). busybox, uboot,
barebox, at91bootstrap3, swupdate, xvisor, linux-backports and
ti-k3-r5-loader have no _MAKE_FLAGS, so for them the patch only
removes HOSTCC="$(HOSTCC_NOCCACHE)" from the kconfig steps, and they
get whatever HOSTCC their own Makefile defines. That is a separate
change from the race you describe, and it should be justified on its
own.

> Important note: Please note that this might break
> 128aa05dd950 "package/pkg-kconfig: pass HOSTCC during kconfig steps", but

the commit is 28aa05dd95, there is an extra leading 1.

Do you have a defconfig where the race happens, or a build log? That
would help to find where the rebuild actually comes from.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
