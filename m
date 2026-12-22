Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0EE606A333
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=amSYtYe6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EEuw/ec4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AA40A60AFC;
	Tue, 22 Dec 2026 22:54:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WonEz_1eNjEM; Tue, 22 Dec 2026 22:54:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5EA4A60AF3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980045;
	b=cSuRL/0vYd2gal1qeMH8LypuUyqipuIMObfFI8sH+lzkgrlOZXtG+Pmn8W1b47kX7ja8
	 cRoP7yT9nnwXN0sJiqFRyuZsm50QEMOpCUdrhCRq9WLfO/hCPuW1MVhdSCXCazjiR8Ddl
	 zi5yeV6qT9Cp/EXwGgW/sbxcpfYqUwxK1GW9GYfr2fAdc+OdABfZHPgTCQeIfyqlbmBo+
	 wrQ7JVDNkNtI/pLDErWJ1xg0M1TNiAF3Nfd8TK9KLgYQw7V4BCJx2UK91Vgm6Zty8FwVS
	 f2/zmwhNYYKVokZGGgXqAaYuTwQz6sfnH3ZOj9xa/9siIiMG3AkZ2c0Ku7RhjhoAgKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=wksMNrONT0jaSIBrlKw+/PrHNveCJVRBrGwNmF6Gzec=;
	b=rY3q1WQK8I2O10cO379mc5aRHQSFj7dXDWm4ORx3EJXtXXI5OfxayiT2vbojnXY//OW2
	 3vTXzpy1tYlMcIQnPArNPqwFQ1FCXpdSXNnCYoehAB/mA+ijVLEV2w8Kpstwxpb21HBKx
	 WCVGHyPpVbPmkUGlVoAOqOYR1Aoq/q4pP/MSmtjxiN5o7rsKw1k7/osdl32tu04nnGLnl
	 YccZ6y2z6E9uQRRWVI61wyunABw3BcAJbk2v8P/m/9Oyuea2jObME9xWHZV9ZuW6RLvlq
	 5fWWmshx85b+BvtvdmYf3fWCaOviMlMmJiAbu2XSmr8MGG97uFcWd2BCYr69yV764jg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980045;
	bh=wksMNrONT0jaSIBrlKw+/PrHNveCJVRBrGwNmF6Gzec=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=amSYtYe63ryb4Kh+wmu3gGWPSuStPZmosutlT0SsEk7vpakm0mYJ7kYcRv1x65fps
	 xX/pwz6wwvlRubBhYiZcQMMJhlGRIpr6m2L5DKy/aHxE30MlNHCD5VYFxIX+KfV9NT
	 hlBfnP0xXm0dTWa2kR8IbiUB5abtS/KVurhOsRh1zISRJt9XiM6pKD9OYkZqS32635
	 sxAZHZsULFn57B6Q0+dk4aPKIqvlf/R+UrOA1r0gsHwHvihcF2nlibqb77kny+4U6R
	 rsxhdWfRig+o7WvhfHYDRJPFyIqvFUCYoZCWwi5Yh78itwPBfCUkoXUdjSAXA1kfyj
	 V46/10Q8tUgow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5EA4A60AF3;
	Tue, 22 Dec 2026 22:54:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EB3E5352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:54:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D0E1A40201
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:54:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7c7Tp2WCkyU5 for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:54:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B4B954019A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=EEuw/ec4
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B4B954019A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:54:00 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8k4xSD0FW4Wdg8k4xf543; Tue, 22 Dec 2026 23:54:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980040; bh=dy63yeK4RYwgrDy9pirZMLkK4CSzEdU2SzDda8Y9o8M=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=EEuw/ec4VgvzPy+9RhH0n3ZS7PRGF46i4FBDYhNy0k7vnbnvn5fxK/C91X1YDRzj1
 kWmSHR3hPc3jNBQn9cGYq39W8MYN6Xn/9Ioj1f7MgdhMahLkGZocRZGHenw5vYecE8
 KqBqcXQaU1q755Q/JhpELjZ6fF7/5ewnNb+comDl8aZDGLhwnvxHjXEJH0Z5dgMehc
 KvNH2ypV8tF1ldVBJx7mzffXJLO3wXyRLlvuCaK1kv3Po39c4G3tkmxQqVyCNTPz2m
 0hjAjH66osDX7twCi7D7NDuV98Yv+Mr/JSOTUqEqcVPQobt/ndAAbx5DTwEyX1YpwW
 jy/Euw8aHmpgQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org, Romain Naour <romain.naour@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Tue, 22 Dec 2026 23:54:00 +0100
Message-ID: <20261222225400.1491224-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260308104659.1118410-1-chakrabortyshubham66@gmail.com>
References: <20260308104659.1118410-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPI9kR1kNvgLlyYd4IDbvTF9ZkWZRK0dmnuPidWaHFRmiV0mgpzn0ls8yD5+mZE/kihA3K7CkRmNn59HwS23TxOsCps/cXq7AcbBCAzNdKBGctGq4Niu
 lD3kmUprS38mMXSokbFGQG6dPcJiKYPvKq1S78IWLKF2nVgbD6J0ORCcqJ7wNE+us09Prn5zCG0rCVCgja/TDrh893Dtzz7bDalceikOK2aKg4FdXLG/ya/x
 rtQYLFZbunUkHtunQ5Rc8TcXlauVj945mgla9F+CUpJry6GcTWEuc6Bz7WNOD3s+ew0PjeNjXtqfIFQtFRT8R5XRk+TVERtVIeMJFEVVCR04JmB5aqPpNREF
 141DyFDD
Subject: Re: [Buildroot] [PATCH] toolchain: add option to build
 statically-linked host toolchain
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

On 08/03/2026, Shubham Chakraborty wrote:
> Add BR2_HOST_STATIC_LINK option to build core toolchain binaries
> (gcc, binutils, toolchain-wrapper) as fully static executables.

I've build tested it on top of current master (033496e3b6) with
br-arm-internal-glibc (gcc 16.2, binutils 2.46) + BR2_HOST_STATIC_LINK=y,
inside the Buildroot CI docker image. It builds, and gcc, g++, cc1,
cc1plus, collect2, lto1, lto-wrapper, as, ld.bfd, ar, gcc-ar and the
toolchain-wrapper are all statically linked. A plain build and an LTO
build (also through a static library made with gcc-ar) of a small
test program work. But there are some issues:

1) The linker plugin is gone. libtool builds the gcc LTO plugin with
   -static, so only liblto_plugin.a gets installed, no
   liblto_plugin.so, and:

   $ arm-linux-gcc -flto -O2 -fuse-linker-plugin a.o m.o -o t2
   arm-linux-gcc.br_real: error: -fuse-linker-plugin is not supported in this configuration

   -flto still works, through collect2 and fat LTO objects, but it is
   slower and not what users get without the option. binutils, on the
   other hand, still has plugin support built in, and the link warns:

   plugin.c:(.text+0xcc2): warning: Using 'dlopen' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking

   which is exactly the host glibc dependency the option wants to
   remove. I think the option should disable plugins in binutils and
   gcc (--disable-plugins / --disable-plugin, and --disable-lto or at
   least say that LTO only works without the linker plugin), and the
   help text must say so.

2) The pkg-autotools.mk change enables static libraries for every
   host autotools package, not only the toolchain dependencies: in
   this build I got libgmp.a, libmpfr.a, libmpc.a, but also libltdl.a
   and liby.a, and with more host packages it means building twice
   every host library. Only gmp, mpfr and mpc (and isl when Graphite
   is enabled) need it, so I'd add --enable-static to those packages
   when BR2_HOST_STATIC_LINK=y instead.

3) The name and the place of the option: BR2_HOST_STATIC_LINK in
   "Build options" reads as "all the host programs are static", while
   it only affects the internal toolchain (and the wrapper with an
   external one). Something like BR2_TOOLCHAIN_BUILDROOT_STATIC_HOST
   in the toolchain menu, depending on BR2_TOOLCHAIN_BUILDROOT, would
   be clearer. Should host-gdb follow it too, for the same SDK use?

4) In the dependencies.sh message, Debian/Ubuntu have no
   "libstdc++-dev" package, it's libstdc++-<version>-dev.

5) It needs a test: there is no test (or autobuilder coverage) for
   such an option, and it would bitrot quickly. A runtime test that
   builds this toolchain and checks with "file" that the binaries are
   static would help.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
