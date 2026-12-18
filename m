Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91369606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 11:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VDWz+0Fz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 666A740BF3;
	Fri, 18 Dec 2026 11:24:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y1U-CM8iVw3C; Fri, 18 Dec 2026 11:24:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 695E440BF9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797593092;
	b=Vu9gjGre28xFuM4xH5VOBRchB3uW14aynx1tXJVDJBexvskp4jIiGpNeojKeYntUkpx4
	 5ssZuV9yF/GMs3vO2lArCs87eZMXhJBYDhL34wLJ8L/Lk5vS2ZCTDGo9NsnqZJNJOG9DX
	 ME4zkfviZKfJ8FwoUQyuqCi0wduu17rZFmzwG43pimTi22bVcH62jJhUt4iqEh+GbMiVB
	 HtD5RHI3o6tKDqdjjuKMsIWvImYCVf8tDEP53zjoJzyw/sIPQ7l04V2843lG35lEq+JBS
	 jA34WcSpKpDsE7STQbwiuGhiTCQ9H0aSagch8pD1ZG3uT3+964dIpZLjm3X/7gDTxJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797593092;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=BzxUulH4R1XaBsKddYZK+DAp1wek0PXrvuCVHEd5tUE=;
	b=cN8t7A1Gghk9QSamyXW+oIRf1TGtQZylHLko6ZQ31O/ttu+RpgtZsec9JvD4GuBNew31
	 lZ80MyG69SCR4qNmXF5sh2tF7cq8VQmT0mwJYIPmL5LlFJOoKewSsPSJgHINrsN/NMGOe
	 j1N2bUz+Q8lWaCn0qhQ2IID7rkUtL750vy555PVbRDDkVDRHoR/6mtpF7zGn7BkL257Ly
	 0x3zbknfoVd0SX2k225lkaIFSHEIQBUT2pLbqaibbIGYFSwPWRMoMQuCn6EuFQWjqQkgm
	 QUM92B0OvHblSnZOAlVcEzMHGPaz67b9JbkkqcVyzcTSeRIhr8DKuamEJMKOI39vjog==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797593092;
	bh=BzxUulH4R1XaBsKddYZK+DAp1wek0PXrvuCVHEd5tUE=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=VDWz+0FzOwhUORij+mzux14Vz8wue6o+7bd3a9dPm4zWFpbOn6pHPuUE+XUuoMV+r
	 fYtKhQRszld1/vzclN/lNuqXjjYTA408TQBky1nkEc7b6bv4dnfSZMp4yxc8Cs8R3z
	 oItIEHrQYoH0hmyWX2PPyR+4S37Bcb4rgFIcPxuBYB/Hbv0/LznCjxOG0yGcTaxVf0
	 Qk18136CG8Wq6+VvA9D2vk2Pk36nl0NFNcgvbVfkboLWkeQDzxQ7yib9g1Eh/ksHRw
	 cJSUUjJHBUFB5KMnhQVd2uxc0zEYSr2vim/hAotnGfyA//T2wpcDb8aQjvyN/sDzBw
	 lwBmbzIpZA61w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 695E440BF9;
	Fri, 18 Dec 2026 11:24:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 78217D7
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5DA4C40286
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7xfl9jWou8o2 for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 11:24:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 49B3B40128
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 49B3B40128
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:47 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so14467075e9.0
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 03:24:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797593086; x=1798197886;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iz2/fdMLbEi+3xFeyZ1IsR6/ITKEO2V5gJ4D2+w+/5w=;
 b=iJE+kHMlQB1B8SFOSWNfpB4TyqHfq2XfAlOEEOl2GmC5zM8yBeZHz7XxoObPmS1JS+
 HqTaUSDyckxXWTjiWbI8nUzmaS1psYf7Xh6KQnkupSkIs5RKqy4+GS7RFnCvsIe+hdsu
 +S8NLvUqXloyI9tHWSv8aLjA6rInochU8yTEzMnnoJKnThVl4bLBNGU7DN6+vXDWeYj4
 uzETp4V/RT9JXo7mHpJjBrzb7sabNkflIAuK/4nxq7L+shVwnwaRjfMfQFJf81/fsNjf
 TtXaTzkIAYPBZFETfIhMOm3zSK1HnsCmltzVT2VR86Cviv+flB5XOhhL6xDbY+t+bEMZ
 RMBQ==
X-Gm-Message-State: AB4q+uGT0moX4VwKa7M9/LpuUAoQeI8Pr4ibCFpIzIeLuIiAKvoWmGGy
 9wX5P6i7M69rnYIlGC9hiZO9uQPvCnlQHoJKNuf+gnWZ6nlNoLml/C3A8RqM+0ikHBcaG0WX0Qt
 kvnEkyc4=
X-Gm-Gg: AZFdTZc9L4hyU9ialOfLoReY5QIiKp1Y5+4eEzvLHYWgeBoIFkJAlYODoT5fkla0VHc
 ASLHC374n0FeZz77lUXUlVSqXy1++imV43dQN2xK8xWDPAMUO/fqNxZAH2RK5HqeNWe7+ctsZLq
 lE4fbCuBPcT9Qwm1fv93X401DpDS4foL9Aern4mMD1oW4OGjanrddeGNxhio0UecdaUhXjcRAm8
 tLhYDB0CnfXuZ31CFF6481/UBrmZ1rt2a6kAvvzy8iq7mJbejPDKFiMIuuoICcSfQufqL1ihYcN
 +h/0OrFG/xPdIQZOlBIgo4AAE7Q4Xz4sQqMUE+7eZF1lgOsUh2nNOk62RYD51abk9Emfy6l5cO3
 zvZUt9RDJHMlW8rGzkTfO1qBkOGroylApfwEePaxfU6Ra/xwrFRr1cno2tXtdtUNBCn7JOVKdRA
 Xl9w0wfsI1daBo+t4lczr/l2BSHr6vfriioyZBHqogtMEWzNKp5XkOALVE+GP2At6rkDKxoeTZ/
 UEGTNZsow2RliL2H3I0mTd8aQIKKaIQFY0LsaaS2/AwlFHSJtlKvUkDBXutM4FqNnGdk8YZbo7b
 rpKLWDZpXLYYKp0egY0NaydFyFW3OYEG2gtRTcHCcaIXixMZK314HeTTxp/InRrVTqNWd5xEJLy
 j4U3h/GytwUSvpTbTOQ==
X-Received: by 2002:a05:600c:46cc:b0:4bc:3ac9:31f1 with SMTP id
 5b1f17b1804b1-4bd9e139c9amr92074445e9.33.1797593085613; 
 Fri, 18 Dec 2026 03:24:45 -0800 (PST)
Received: from debian-hp-1 (ip-94-140-185-241.reverse.destiny.be.
 [94.140.185.241]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b5d08sm279746575e9.14.2026.12.18.03.24.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:24:45 -0800 (PST)
To: buildroot@buildroot.org
Cc: thomas.perale@mind.be, titouan.christophe@mind.be,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri, 18 Dec 2026 12:24:12 +0100
Message-ID: <20261218112427.2019985-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x 0/6] package/libffi: security bump to
 version 3.8.3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series depends on a patch that is not applied to master yet:
https://patchwork.buildroot.org/project/buildroot/patch/20261209205515.3025811-1-yegorslists@googlemail.com/

Patch 6 is a copy of this patch. If the maintainer applies the patch
to master first, use the master commit for patch 6 instead.

This series updates libffi on 2025.02.x from 3.4.6 to 3.8.3.

libffi 3.8.1, 3.8.2 and 3.8.3 fix approximately 100 GitHub security
advisories. Their severity is medium or low, and none has a CVE ID.
Most of them are ABI errors in the architecture ports: a call or a
closure with a specific signature (for example a struct by value,
long double or many floating-point arguments) reads or writes the
wrong memory. Some of these errors are on ports that Buildroot uses
(ARM, AArch64, x86-64, MIPS, RISC-V, PowerPC), and some are also in
3.4.6. The advisories for static trampolines do not apply, because
Buildroot builds libffi with --disable-exec-static-tramp.

The fixes apply to the 3.8.x code, which is very different from 3.4.6.
Thus a backport of each fix to 3.4.6 is not practical. This series
takes the version bumps from master (patches 1 to 5) instead.

The soname does not change (libffi.so.8). The 3.8.3 library only adds
symbols, thus the binaries that are already built continue to work.
The four ARC and OpenRISC patches are in upstream since 3.4.8 and the
series removes them. The MIPS patch continues to apply.

Patch 6 fixes a regression that 3.8.3 causes. libffi 3.8.3 uses
pthread_atfork(), but it does not link with -lpthread. With
glibc < 2.34, the link of programs that use libffi fails:

  libffi.so.8: undefined reference to `pthread_atfork'

On 2025.02.x, this problem occurs with the default external toolchain
for ARM cores without NEON (Linaro 2018.05, glibc 2.27). Patch 6 is
the pending master patch from Yegor (see above).

Tested with these runtime tests on 2025.02.x (all OK):
- tests.package.test_python_gobject.TestPythonPy3Gobject (Linaro
  2018.05 toolchain, glibc 2.27; fails without patch 6)
- tests.package.test_python.TestPython3Py
- tests.package.test_python_cryptography.TestPythonPy3Cryptography
- tests.package.test_lua_cffi.TestLuaLuaCffi

Bernd Kuhls (3):
  package/libffi: bump version to 3.5.2
  package/libffi: bump version to 3.7.1
  package/libffi: bump version to 3.8.0

Peter Seiderer (1):
  package/libffi: security bump version to 3.8.3

Thomas Petazzoni (1):
  package/libffi: bump to version 3.4.8

Yegor Yefremov (1):
  package/libffi: fix linking with glibc < 2.34

 package/libffi/0002-arc-Fix-warnings.patch    | 56 -------------------
 ...ith-lpthread-when-needed-for-pthread.patch | 41 ++++++++++++++
 ...ot-use-mov_s-and-movl_s-instructions.patch | 45 ---------------
 ...ffi.c-fix-prototype-of-ffi_call_SYSV.patch | 47 ----------------
 ...-ffi.c-fix-incompatible-pointer-type.patch | 50 -----------------
 package/libffi/libffi.hash                    |  6 +-
 package/libffi/libffi.mk                      |  2 +-
 7 files changed, 45 insertions(+), 202 deletions(-)
 delete mode 100644 package/libffi/0002-arc-Fix-warnings.patch
 create mode 100644 package/libffi/0002-configure-link-with-lpthread-when-needed-for-pthread.patch
 delete mode 100644 package/libffi/0003-arc-Do-not-use-mov_s-and-movl_s-instructions.patch
 delete mode 100644 package/libffi/0004-src-or1k-ffi.c-fix-prototype-of-ffi_call_SYSV.patch
 delete mode 100644 package/libffi/0005-src-or1k-ffi.c-fix-incompatible-pointer-type.patch

-- 
2.54.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
