Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6533606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TUeiil18
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B3D5D80BAD;
	Wed, 30 Dec 2026 21:57:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xzzCRLU0cKC2; Wed, 30 Dec 2026 21:57:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F15E480B83
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667851;
	b=Pe/9aum1GSIzYVVF/MEJTZCNQzLSDacrsnszxD3WZ0QLvZuQ1blMuU/5bB48FdYVlSF7
	 RqsQRRy3dL2+q/WnOEkcOMbbs7bvG5mKh0jECVwPqv73iGNKhtxmLbqXTSbZHRu2r7rsH
	 1z3jurNCGsHLY3NZwf8WlLFu3A3jYnjGRGkRKgfm3r7Hv28KHMDmlBn0rIQTqq1PVSCNt
	 vmk+W4k6c+dTkph3/0rAXZlR49j/0UHEKCR1oHCNzaA9YcO/srpRlievamofCl+OHI8SB
	 xoJUVf808TYIoYdsNM3fV4rBq06BcoAJI7gHa+otK5wiEc8iWi8RWjWSuLsAUgeHpcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667851;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:X-Received:
	 X-Received:Received:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-DetectorID-Processed:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pdB+SkXmhUgh6tlAlf+GnYwKTGfcXGxMAj+9MQ+CWRY=;
	b=j4tc6jRQ9PwOubZXwkKGEBVfoKT0XhUv8T3+Yk+dx3mNt8gZah8i4DMAq4Ai/OrbMwc4
	 SZfkfnnKr3V4c7QxE88Fryhu7uymViZHwwNR/AR/2ndkNvGIyoCgXQtTwnYlaJZwFSjNq
	 bDBuwzPhF1doriQgMk7BfNGzjoN9an18VtAWYjd7co/DJHpufoCc3WRzc8e7EZuV1UMLz
	 J48Ps22wiKY49Mrv5yFyKq24R+h/HC5xUWgcJFLfkyXVldpJwQ8tVXo3KuSf5qm8UDWBu
	 Jiu1c8vRk6nwOoA4ezTZY1bxLctD3OYPERfDQpPmvKZAQzcK8q+fAZ1njxvMSxult5w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667851;
	bh=pdB+SkXmhUgh6tlAlf+GnYwKTGfcXGxMAj+9MQ+CWRY=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=TUeiil185YJL2Wq8rUPclRvEbTyrWxKNm0kf88V6PQjCnn4/vl110aIowYJ38eokA
	 7dLGoDtfFndRbUpCgHTu33TgqMmTdd8dQznCoIU+BlpCaqVg1BR/kfHHyGY8Cj7Np9
	 aM2Af9+LXfHn0GmtVmrIdFjgPOd0YZ/niQ3qmL27Wb/jYhq/uEKfDLZSWqWb0X/gHR
	 HMqb6xF2C8JsgFsKG74FdtGPkOzjfuh4Q/g6yOwY4vHUyp57rP9tnAYqM84OaZ/rXo
	 X6uWVGbkt8aVTPFtTn7H3QL74iVijngMQ1tCmWlsDA5i6jA4fjK3NDLeVzrSomzVqO
	 3t/Hu7q5G8R4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F15E480B83;
	Wed, 30 Dec 2026 21:57:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E3B81A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 63616807AD
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hjk059RuMRL6 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:57:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 528E180795
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1062; helo=mail-pj1-x1062.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pj1-x1062.google.com (mail-pj1-x1062.google.com
 [IPv6:2607:f8b0:4864:20::1062])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 528E180795
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:22 +0000 (UTC)
Received: by mail-pj1-x1062.google.com with SMTP id
 98e67ed59e1d1-3b9c0600071so4951341a91.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667842; x=1799272642;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Jc01iD4ddTW7lyt2dD920oIkaqsJbsVd4azopOAx9e4=;
 b=Te/9vor4Vfkn6tn+4YgCmp1Zt8ncxqvOsJJ8S7VHL8Mrc+CLLL/QBEF7Vvq+o4y6Wk
 4fOlHdeiaUzaZldPtmj2ewteZ51k8fS0ZIJde6SJsbbN0wztU9fc+3BTpjEQ9q583aPV
 4MSpt05l15Gnzdh9NRQk3N+eiVVxVOFeWh0yamzCtBbC1W1lMGThoCFPqqps3TYYmDkr
 k+/XdomAx6L4BlCFJvHRRaZxxTc/Z7g62mfR7z3sf2uPSwm8tpUC6Gfh4HA1g3Kjigvt
 Q/cJwt5nzgVDm8jDcmfTKm/UnkvgB31WamFIwXTdkzMlJOAAFZ21lVy2afja2tJl+5HU
 V0Og==
X-Gm-Message-State: AB4q+uHpIOxzKNH+yW6dfbLF2Z1gVMoH2+AvBlCFGHmL0iNNvJMjy3+X
 bA4/DQHkE9PYAqnpM6TJnPHIwDwTIdOq26R1Grq7hFuj08VhfP2kGuNOUVFhhSlm884cF3YxDSL
 ghPFvf2+m3mZECYvkcHM1V2ObpE/0Vzo7L0MUIHUibgSKBnaIVEKcFEQru5wtA6ty/qWcQTmHTp
 j5Sl0chJnOWsNiKfHmu5ON4mMaYvYAQ2v3YFnDO3xJ+MibzMy8we8nwGngj0h4KbibLi8NHh6uG
 cPPzvoTs2Qke/4Jsw==
X-Gm-Gg: AZFdTZf/9MJDG/1KmjqFFx1852OUuMI5UedDox6d52IkDBjwKXzzpfIQIB1mQ0o14Xp
 WdOWS/vVFgSAdPQ4UVWCL7hWsQEW6NIJnltuFqdvM032AE+XOiuvrE05nSpyckvuxDV9GjLAvYJ
 rkRDmZjp4BCbXTOZBNCeC96SHxw8sAOWLIdocdmZc9Uqp062zPXfw5DI4gYaM1PLRpQSKiG/8tE
 HQYXEBmdYIK+OKakB+xqylv1IIJ4b/Ar/+zyNu0MjFqRFOjlKflEQyyO63KnxW3Kh/xZ/MRB8oL
 ZXqxfyiNZDff7fxZ346aRlUnAapFUT1+4DjvD3uM/fXrBbVkEq2ldT9xJRDgjhbuklIKzw4YCRO
 g6uGL0GsqSRgWFB/NArwsOnsFKXKW65V3FGgCWAT5zjG6XY5zP6szgVyjzizkGQN64mqB2lQ0tM
 1vy2moYgP9aZ0+Q9Q/qFeF49ZmyWilNhGs/krVdA58zYP4bzeh
X-Received: by 2002:a17:90b:4d83:b0:3bb:c9da:522a with SMTP id
 98e67ed59e1d1-3bbc9da53edmr21401981a91.56.1798667841625; 
 Wed, 30 Dec 2026 13:57:21 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b9c9340f6bsm23766336a91.3.2026.12.30.13.57.20
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:57:21 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1d46385cbf3so11871888c88.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:19 -0800 (PST)
X-Received: by 2002:a05:701a:cbdd:20b0:1c3:b66d:e161 with SMTP id
 a92af1059eb24-1c9b76f9b86mr25934768c88.11.1798667838523; 
 Wed, 30 Dec 2026 13:57:18 -0800 (PST)
X-Received: by 2002:a05:701a:cbdd:20b0:1c3:b66d:e161 with SMTP id
 a92af1059eb24-1c9b76f9b86mr25934725c88.11.1798667837787; 
 Wed, 30 Dec 2026 13:57:17 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c153320c87sm106719195c88.0.2026.12.30.13.57.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:57:16 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:56:48 -0800
Message-ID: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 00/25] Support building the Linux kernel out
 of tree
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Florian Fainelli via buildroot <buildroot@buildroot.org>
Reply-To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Gary Bisson <bisson.gary@gmail.com>,
 =?UTF-8?q?J=C3=A9r=C3=B4me=20Pouiller?= <jezz@sysmic.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Bernd Kuhls <bernd@kuhls.net>, Thomas Perale <thomas.perale@mind.be>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Arnout Vandecappelle <arnout@rnout.be>, Petr Vorel <petr.vorel@gmail.com>,
 Spenser Gilliland <spenser@gillilanding.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Pascal de Bruijn <p.debruijn@unilogic.nl>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Romain Naour <romain.naour@gmail.com>,
 Mahyar Koshkouei <mahyar.koshkouei@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This series lets a package be built out of tree, i.e. with its sources
in a directory separate from the build directory, and enables it for the
Linux kernel.

For a large source tree such as the kernel, this matters for the
LINUX_OVERRIDE_SRCDIR workflow: the rsync step is slow, doubles the disk
usage, and leaves the developer's tree and the build directory out of
sync. With this series the kernel is configured and built with
O=output/build/linux-<version> (or linux-custom with an override), and
the sources in the overridden directory are never written to.

A package opts in with <pkg>_SUPPORTS_OUT_OF_TREE = YES, and is then
always built out of tree:
  - without an override, the tarball is extracted and patched in
    output/source/<pkg>-<version>, and output/build/<pkg>-<version> only
    contains the generated files;
  - with <pkg>_OVERRIDE_SRCDIR set, the overridden directory is used in
    place, with no rsync, and the build directory is
    output/build/<pkg>-custom.
Only linux opts in for now, all the other packages are unchanged.

Most of the groundwork comes from the out-of-tree work Thomas Petazzoni
and Yann E. Morin did in 2015-2017, which was never merged. It has been
rebased on current master, and extended to cover the custom logo, custom
device tree files, and linux-tools. Their authorship is preserved.

Series overview
===============

Patches 1-2, two pkg-hare fixes found while reviewing v2, independent of
the rest of the series.

Patches 3-10, infra preparation:
  - introduce a global SRC_DIR, then <pkg>_SRCDIR (where the sources are)
    and <pkg>_BUILDDIR (where the package is built), and <pkg>_SRCSUBDIR
    (<pkg>_SRCDIR/<pkg>_SUBDIR); the source-related stamp files now live in
    <pkg>_SRCDIR. Nothing changes for existing packages;
  - fix up the users of LINUX_DIR that need the build directory
    (boot-wrapper-aarch64, mxs-bootlets, the linux extensions), and run
    the kernel version probing from the build directory.

Patch 11, the kernel:
  - add <pkg>_SUPPORTS_OUT_OF_TREE, which defaults to NO so that an
    infrastructure can later change the default (e.g. autotools, with
    a per-package opt-out). A package that sets it has its sources
    in $(SRC_DIR) (output/source) and is built in $(BUILD_DIR), with
    kconfig called with -C $(SRCDIR) O=$(BUILDDIR). When
    <pkg>_OVERRIDE_SRCDIR is set, the rsync step is skipped and the stamp
    files go in the build directory. <pkg>-dirclean and make clean also
    remove the extracted sources, but <pkg>-dirclean never removes an
    overridden directory;
  - opt linux in, in the same patch. When the sources are overridden,
    Kbuild requires a clean source tree for O=: a tree with a stale
    .config, include/config or arch/*/include/generated is rejected by
    kbuild itself;
  - the defconfigs that read kernel configuration fragments from the
    kernel sources are moved to $(LINUX_SRCDIR).

Patches 12-21, host/target consistency. When the sources are shared
between the host and the target variant of a package, they must not be
patched differently, so:
  - sync the host and target patch hooks, and fix omniorb, lua and perl
    which did different things between the two variants;
  - have host packages inherit the extra downloads and apply the libtool
    patch to host libtool;
  - error out for packages that autoreconf without the libtool patch;
  - replace $(PKG)_DIR with $(@D) where this is possible.

Patches 22-23, the parts that write to the kernel sources:
  - the custom logo (BR2_LINUX_KERNEL_CUSTOM_LOGO_PATH) and custom device
    tree files (BR2_LINUX_KERNEL_CUSTOM_DTS_PATH and
    BR2_LINUX_KERNEL_CUSTOM_DTS_DIR) are copied into the kernel sources.
    With an overridden source directory, linux is built from a "shadow"
    tree: real directories whose files are symbolic links to the original
    tree, created by the new support/scripts/symlink-tree. Files are
    replaced rather than written through the links, so the overridden tree
    is never modified;
  - linux-tools checks which tools are available in $(LINUX_SRCDIR)/tools,
    and builds them in a shadow of that directory, because several of the
    kernel tools build in place, and some (mm, tmon) do not support
    OUTPUT/O= at all. This also covers the PCI endpoint selftests path.

Patches 24-25:
  - packages that read kernel headers from the source tree use
    $(LINUX_SRCDIR) instead of $(LINUX_DIR);
  - document the feature and the new variables in the manual.

Things this series intentionally does not do
============================================

  - Only linux opts in. The other packages still extract and build in
    output/build/<pkg>-<version>, and still rsync with an override. Other
    packages can opt in later, with the same variable.
  - The "hooks sanity check" and "host inherits the target hooks" patches
    of the original series are not included: they do not work with the
    infras that register per-name hooks (e.g. golang).
  - The Python 2, asterisk and RTAI patches of the original series are
    dropped: those packages are gone or no longer need them.
  - With an overridden kernel directory, the patch step does not run, so
    the Xenomai kernel extension is not applied: the overridden tree must
    be prepared by the user. This is how the extension already behaves on
    master.

Testing
=======

This series is based on master (0be8e2b7e4e5). All of the following were
built with the series applied, from scratch, with the results compared
with and without an overridden kernel source directory:

  - qemu_x86_64 and qemu_arm_vexpress: all four combinations build and
    boot to a login prompt in QEMU, and the content of target/ is the same;
  - raspberrypi4_64_defconfig, with the Raspberry Pi kernel sources
    stock and overridden, and with a wide package set on top (autotools,
    cmake, meson, perl, python, cargo, golang (delve), waf, luarocks,
    hare, ffmpeg, libvpx, a kernel module, u-boot and the linux-tools gpio,
    iio, perf, pci, cpupower, rtla, tmon and usbtools): the list and size
    of the files in target/ are identical, except for a few files that
    embed the build directory path. The same set also builds in the
    Buildroot CI docker image with no network access;
  - a custom logo and a custom device tree file with a #include (using
    both BR2_LINUX_KERNEL_CUSTOM_DTS_PATH and _DTS_DIR), without an
    override, and with an override where the overridden tree is left
    unmodified;
  - lua 5.5 with BR2_PACKAGE_LUA_32BITS (the target interpreter has
    32-bit integers and the host one 64-bit integers), omniORB and ICU;
  - <pkg>-dirclean, -rebuild, -reconfigure, -legal-info, -source,
    show-info, make clean, and linux-rebuild-with-initramfs with an
    override;
  - every patch of the series builds, tested on a small package set.

The Xenomai extension was only exercised with a fake Adeos patch, since
the Adeos/ipipe patches are no longer available: the preparation script
runs against the extracted kernel sources, but I could not build a real
Xenomai kernel. RTAI is gone from master.

Known issues, not caused by this series and identical with and without it:
xtables-addons does not build with the Raspberry Pi 6.12 kernel, and
some linux-tools selftests (mm) fail to link.

Not tested: booting on real hardware, and the defconfigs that were only
adjusted to read their kernel fragments from $(LINUX_SRCDIR) (stm32*,
octavo_osd32mp1_*, ls10*, lx2160ardb): the paths were checked, the
boards were not built.

Changes
=======

Changes in v3 (thanks to Giulio Benetti for the thorough review and testing):
  - rebased on current master;
  - new patches 1 and 2: pkg-hare did not really build the "all"
    target, and joined <pkg>_SRCSUBDIR and Makefile without a slash;
  - patches 3-5 (infra): SRC_DIR is introduced before the stamp rules
    that use it, so that every patch builds. The <pkg>_SRCDIR/_SRCSUBDIR
    split is now done in the patch that fixes the _SRCDIR and _BUILDDIR
    values, and the "prepare removal of <pkg>_DIR" patch became "use
    <pkg>_SRCDIR for the source-related stamp files". This keeps
    .stamp_extracted at the package root at every step (it used to move
    under libltdl and back for libtool). The dircleaned stamp stays in
    <pkg>_DIR so that dirclean removes the whole tree;
  - new patch 6: drop the configure cache variables of
    boot-wrapper-aarch64, which configure no longer uses and which
    contained the kernel directory twice;
  - patch 7 (boot-wrapper-aarch64): adapted to the removal of the above;
  - patch 8 (mxs-bootlets): rebased on MXS_BOOTLETS_SED_ZIMAGE, and
    keeps its suffix argument;
  - patch 9 (linux extensions): drop the RTAI hunk, the extension is gone;
  - patch 10 (LINUX_VERSION_PROBED): the commit log says this only makes
    the intended directory explicit;
  - patch 11 (linux: build out of tree):
    - <pkg>-dirclean never removes an overridden source directory, even
      when it is located in $(SRC_DIR), and the manual warns that make
      clean removes output/source and output/build;
    - the stamp files of an overridden package live in the build directory
      for packages that use the local site method as well;
    - the package directory is created when configuring, as it may not
      exist yet when the sources are elsewhere;
    - the defconfigs reading kernel configuration fragments from the
      kernel sources use $(LINUX_SRCDIR);
  - patch 12 (sync host and target patch hooks): the commit log explains
    that the ICU custom data is now also copied in the host source tree,
    and that it only affects the host build;
  - patch 14 (lua): rebased on Lua 5.5 (5.3 is gone) and add the LUA_ROOT
    override to the 5.5.1 patch;
  - patch 15 (host extra downloads): test the origin of the variable
    rather than using ifndef, so that a host package can opt out by
    defining an empty list, and document it in the manual;
  - patch 16 (libtool post-patch hooks): the timestamp hook is also kept
    as a pre-configure hook, so that reconfiguring after touching
    libtool.m4 does not trigger an autoreconf in the build step;
  - patch 17 (libtool-patch for host libtool): the commit log describes
    the effect on autoreconf-ed packages, e.g. fbv no longer runs
    LIBTOOL_PATCH_HOOK because it gets the patched libtool from
    host-libtool;
  - patch 19 (perl): the commit log explains why host-perl needs
    perl-cross;
  - patch 20 (autotools): the check is done after the host defaults are
    inherited, so that it also catches the host variants, and the subject
    now says "error out", as this is what it does;
  - patch 22 (custom logo and devicetree): support/scripts/symlink-tree only
    removes a destination that does not exist, is empty or that it created
    itself (marker file), and refuses any other directory;
  - patch 25 (docs): mention BR2_LINUX_KERNEL_CUSTOM_DTS_DIR, where the shadow
    is created, and the make clean warning;
  - the subject of the series no longer mentions LINUX_OVERRIDE_SRCDIR.

Changes in v2 (relative to v1, the patch numbers are those of v2):
  - patch 3: removed a leftover "WIP" note from the commit message;
  - patch 9: as suggested by Thomas and Arnout, out-of-tree is no longer
    only used with <pkg>_OVERRIDE_SRCDIR: a package that sets
    <pkg>_SUPPORTS_OUT_OF_TREE is always built out of tree, with its
    sources extracted in output/source. SRC_DIR is now a separate
    directory, and dirclean and make clean remove it. Patches 20 and 23
    are adapted accordingly;
  - patch 12 (lua): the host variant also modified luaconf.h, to set
    LUA_ROOT, in a host-only post-patch hook. As suggested, this is no
    longer done on the shared sources: the Buildroot patch now lets
    LUA_ROOT be overridden, host-lua sets it in its CFLAGS, and the
    installed host luaconf.h is adjusted in a post-install hook;
  - patch 17 (perl): as suggested, revert 8dea6e7c089c ("package/perl:
    apply perl-cross patch only on target perl"): the perl-cross patch is
    a normal package patch again, applied to both variants, and the
    PERL_POST_PATCH_HOOKS hook is dropped.

Regards,
Florian


Florian Fainelli (8):
  package/pkg-hare: really build the 'all' target
  package/pkg-hare: fix path to the Makefile with <pkg>_SUBDIR
  boot/boot-wrapper-aarch64: drop unused configure cache variables
  linux: build out of tree
  linux: support custom logo and devicetree files in out-of-tree builds
  package/linux-tools: support an out-of-tree kernel build
  package: read kernel headers from LINUX_SRCDIR
  docs/manual: document out-of-tree package builds and the new srcdir
    variables

Thomas Petazzoni (7):
  infra: introduce a global SRC_DIR variable
  package: use <pkg>_SRCDIR for the source-related stamp files
  packages: sync host and target patch hooks
  omniorb: avoid target-only patch hook
  lua: rework post-patch hook usage
  package/libtool: use post-patch hooks
  package/{ffmpeg,libvpx}: use $(@D) instead of $(pkg_SRCDIR) when
    possible

Yann E. MORIN (10):
  package: fix <pkg>_SRCDIR and <pkg>_BUILDDIR values
  boot/boot-wrapper-aarch64: needs LINUX_BUILDDIR
  boot/mxs-bootlets: needs (BAREBOX,LINUX,UBOOT)_BUILDDIR
  linux/extensions: point to proper _SRCDIR and @D
  linux/linux: LINUX_VERSION_PROBED should run from build directory
  infra: host packages inherit the target extra downloads
  package/libtool: also apply libtool-patch to host libtool
  package/perl: apply the perl-cross even for the host variant
  infra/autotools: error out for package that autoreconf without libtool
    patch
  packages: replace $(PKG)_DIR with @D where possible

 Makefile                                      |  3 +-
 .../boot-wrapper-aarch64.mk                   | 14 +---
 boot/mxs-bootlets/mxs-bootlets.mk             |  6 +-
 configs/freescale_lx2160ardb_defconfig        |  2 +-
 configs/ls1028ardb_defconfig                  |  2 +-
 configs/ls1043a-rdb_defconfig                 |  2 +-
 configs/ls1046a-frwy_defconfig                |  2 +-
 configs/ls1046a-rdb_defconfig                 |  2 +-
 configs/octavo_osd32mp1_brk_defconfig         |  2 +-
 configs/octavo_osd32mp1_red_defconfig         |  2 +-
 configs/stm32f469_disco_sd_defconfig          |  2 +-
 configs/stm32f769_disco_sd_defconfig          |  2 +-
 configs/stm32h747_disco_sd_defconfig          |  2 +-
 docs/manual/adding-packages-generic.adoc      | 16 ++++
 docs/manual/using-buildroot-development.adoc  | 46 ++++++++++++
 linux/linux-ext-xenomai.mk                    |  4 +-
 linux/linux.mk                                | 41 ++++++++--
 package/a10disp/a10disp.mk                    |  2 +-
 package/android-tools/android-tools.mk        |  1 -
 package/binutils/binutils.mk                  |  1 -
 package/ffmpeg/ffmpeg.mk                      |  2 +-
 .../flutter-adaptive-scaffold-example.mk      | 10 +--
 .../flutter-animations-example.mk             | 10 +--
 .../flutter-go-router-example.mk              | 14 ++--
 .../flutter-image-example.mk                  | 10 +--
 .../flutter-markdown-example.mk               | 10 +--
 .../flutter-rfw-local-example.mk              | 10 +--
 .../imx-alsa-plugins/imx-alsa-plugins.mk      |  2 +-
 package/freescale-imx/imx-lib/imx-lib.mk      |  2 +-
 package/gcc/gcc-final/gcc-final.mk            |  2 +-
 package/gdb/gdb.mk                            |  1 -
 package/gstreamer1/gst1-imx/gst1-imx.mk       |  2 +-
 package/icu/icu.mk                            |  1 +
 package/libtool/libtool.mk                    |  5 +-
 package/libvpx/libvpx.mk                      |  2 +-
 package/linux-backports/linux-backports.mk    |  2 +-
 package/linux-tools/linux-tool-cpupower.mk.in |  8 +-
 package/linux-tools/linux-tool-gpio.mk.in     |  6 +-
 package/linux-tools/linux-tool-hv.mk.in       |  6 +-
 package/linux-tools/linux-tool-iio.mk.in      |  6 +-
 package/linux-tools/linux-tool-mm.mk.in       | 10 +--
 package/linux-tools/linux-tool-pci.mk.in      | 12 +--
 package/linux-tools/linux-tool-perf.mk.in     | 29 +++++---
 package/linux-tools/linux-tool-rtla.mk.in     | 10 +--
 .../linux-tools/linux-tool-selftests.mk.in    | 15 ++--
 package/linux-tools/linux-tool-tmon.mk.in     |  8 +-
 package/linux-tools/linux-tool-usbtools.mk.in |  6 +-
 package/linux-tools/linux-tools.mk            | 20 ++++-
 package/lua/5.1.5/0001-root-path.patch        | 24 +++---
 package/lua/5.4.9/0001-root-path.patch        | 11 ++-
 package/lua/5.5.1/0001-root-path.patch        | 11 ++-
 package/lua/lua.mk                            | 18 ++++-
 package/ncftp/ncftp.mk                        |  2 +-
 .../omniorb/0002-optional-appl-services.patch | 29 ++++++++
 package/omniorb/omniorb.mk                    | 26 +++----
 package/pciutils/pciutils.mk                  |  2 +-
 ...gure-keep-_GNU_SOURCE-in-build-flags.patch |  0
 package/perl/perl.mk                          | 11 +--
 package/php/php.mk                            |  2 +-
 package/pkg-autotools.mk                      | 28 +++----
 package/pkg-cargo.mk                          |  8 +-
 package/pkg-cmake.mk                          |  8 +-
 package/pkg-generic.mk                        | 74 ++++++++++++++-----
 package/pkg-hare.mk                           |  8 +-
 package/pkg-kconfig.mk                        | 48 ++++++------
 package/pkg-luarocks.mk                       | 10 +--
 package/pkg-meson.mk                          | 26 +++----
 package/pkg-perl.mk                           | 12 +--
 package/pkg-python.mk                         | 10 +--
 package/pkg-qmake.mk                          | 14 ++--
 package/pkg-waf.mk                            |  8 +-
 .../xdriver_xf86-video-imx.mk                 |  2 +-
 support/scripts/symlink-tree                  | 70 ++++++++++++++++++
 73 files changed, 548 insertions(+), 289 deletions(-)
 create mode 100644 package/omniorb/0002-optional-appl-services.patch
 rename package/perl/{perl-cross => }/0001-configure-keep-_GNU_SOURCE-in-build-flags.patch (100%)
 create mode 100755 support/scripts/symlink-tree

-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
