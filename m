Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9516606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JUKXi547
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C8E14606A9;
	Thu, 24 Dec 2026 10:59:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MPXZXjREidwe; Thu, 24 Dec 2026 10:59:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 480D660B6D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109948;
	b=Ld+emxStckaeaOPLEvcdRXzikr+IFROvyk6sul1fzo+2RS+SkbvWLQ2k4f32oYsj7UtA
	 sjSDbTSaF0tVHdKQyZX5o8rYApFa9mxXHPpUhP2a3A8UVQkNDhDiiwewlVg/LRLqy9po0
	 lMgkSIcpt7rj540pvE1oJVhSpBSMqta7WuOgVrV0EaB8VRBxrBbV7f3ppa4PY9bwRV0ux
	 1N2mOuE/GTS05E4vjGQ9436YYOhSGf+BOgoomErivCAaTy48NSmPq+A1elK6DvoZzhFK4
	 earnCBy7eIj0/PtiUQf4zYCFeulBpIBW+Ld3vi/VXrM+fOQEsMiFNXnIB3zCMJVVGfA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109948;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=tSWSW/XmJWsX0/osmM1sM7hC976AtU983XPc5XOuwKg=;
	b=KU4rm5D2ZkRSEMGbLD6IjMDP8qqTYurMGT3auJ+1B+Kfrfu3xsraOXD/+vuzjUfBooMG
	 T4AmSuNyGWOlgQvwchh6uJYKROjTSQ9skiahl0H5r4+yrSg1JQNyEtnFpaMPK6yrYQCCS
	 kz5ITjJBprVniv61KT0t6s1+cLVISfpuRKbG3x9So3ATSIKqmIcYtUHPVYe36dgVom5QC
	 bKwIfyXrza3K36Lqf3Zwcby+ZVPQxz84M0xZ6znkS0CfsZ+GyD4QELzKX31YJ21f/pufZ
	 vvWeqPilzrM/u06XjmTdPZg8+JBla1SBkiJxLiTU2rq0G4qUeubR9hhvUmtX3F1WvgA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109948;
	bh=tSWSW/XmJWsX0/osmM1sM7hC976AtU983XPc5XOuwKg=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JUKXi547RmmN6J3HREO5UFHFiPtxyBR0rDU7+YMkYOsgyYRQ4PihMRLkbexuXSiyu
	 97RcupEEC+wxomQBdLnAMo4Mx5bPbX+Gl+w+lcVwNRgQ+vXu/Y8mxN6inQWubcdegw
	 OrvEhTYiEPzPfJ71e+UmOmn7dtKHdHjjNHNWGa6wn4KbnWbo8nWnHnMZgo5nGNMiYJ
	 tZExhb/IyJJ1PRUzyL0rmeNvJ2YtcKkyh9bVsRDS+itrf0wB3c+nGM8hxIB8SJHRFc
	 FXOw40gDobu0i8fIX0KRNTJ7Mf8Ww/xFyP+D0HTBCmmrmyS25eDpwuHVkHhNTl8hDy
	 Su3PaTzWhzaHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 480D660B6D;
	Thu, 24 Dec 2026 10:59:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 868FCD3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7829960B92
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t6jM-qMOWIWi for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:59:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CC8CD60BED
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CC8CD60BED
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:02 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4eff4679153so2120042f8f.2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:59:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109941; x=1798714741;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=f+wmi1dkPNUA7kFuupJUjI2QPzaQd/Tpda2hG93XYA0=;
 b=rNAH3EU9rJrxL81ySoV3VY333GDONat4/I9wqzYU8c7rscVddPsCHWnjM9MfnCjNbI
 NE1eQSpWVaF+9teriAIy51ZTH3F6xnyE/q+SIQx9NzzsTk2+h8ZrlR9AyR5XqhP3p4T8
 dnpuWU8wc0QfzN7vg49A5BN6tqWAwkqjchR1VDyUKuQzD2x/C9JIFbsmNGIMCIZj4hXC
 Jam73A/w8RbBYUVvudsghlvvVRoG/XxkXS0Zl4xO6zXT4mvr82/ClHF7rULrce/FiacP
 jebWiJNxZG+D2SyJmATvO6Ln5Oe3nBRPEgFOJ8HOJBPeTq9rLrXuN9dCRkEwlBDG+98n
 8sNA==
X-Gm-Message-State: AB4q+uHa/rc7Hk/Kcw7R0aQla7+38crQi6ueKsbCRGP2QcNyKy0Q/gKa
 Lg+9kNWNkB0U0x9yB/cBmJNayLlQhx/3i2Bcw9KR063nU4V/DGfoB2+UdQyboQwRWa85AYRRKs8
 eYPtnaxU=
X-Gm-Gg: AZFdTZfcSe5sADnn0Ao64fvUjaFZB9i5kLPE4cHASsQrTIFHIXz94c+3msdmK2359Rg
 niCT4bIaooOzlXby2zcctgie8NKM8y6up/V73MhyQkAGNjYwma3tB+Hz7YsTZ5wgPg/38G+NePK
 Fsg7gJ2RxNugu66IYtHMDNzWwD8Y82GRFeU3ZJUlpS7I9A7qqL3iPko8H6c1iMpyV9jC9w2CVhU
 ZRGtPQZtAx04BfFmsN/5a+K0+ziWXV4bGIb80JGt4x7NJrCvLAW/flbiCiB1twId5/q6vTeyQjs
 O4rJaIMWtVulcfhujHnHwvQ71poM96ieNOrPhFVYJdoJw49R/6VMluMsgFwmrB9lVFEsFo/yjSG
 pv39HWmhX/qceH41BcBOegboitE+2MKF/59AQnUQoQZkWc4h2xGGqd8sX2xKtyYN9BHq/PtNn27
 OWj5whRGCfDl3zik1svvEoxlKfu0gBwKEwyBAe8xNtvE6yQw6eniD6QDUxRkBy/URheXPIxlCfc
 Vp5WkV+rDBYNfc0hkkg7EIRNM7L2v4IcRZw5nl0YbGUfZnYXi2596HuwekWVUcR6tQIYcckCcsD
 4vZoKzWkkxeGc3TFtRHjMtVOepn4koUlNult1dwwnuDobt86Hwpu
X-Received: by 2002:a05:6000:184a:b0:4eb:ef33:8fec with SMTP id
 ffacd0b85a97d-4effe8c3a0amr16595900f8f.15.1798109940786; 
 Thu, 24 Dec 2026 02:59:00 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134464036sm15107761f8f.10.2026.12.24.02.59.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:59:00 -0800 (PST)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:58 +0100
Message-ID: <20261224105859.689628-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217153253.1868125-1-giulio.benetti@benettiengineering.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3] package/wireshark: security bump to
 version 5.0.1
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Release notes:
> https://www.wireshark.org/docs/relnotes/wireshark-5.0.0.html
> https://www.wireshark.org/docs/relnotes/wireshark-5.0.1.html
> 
> 5.0.1 fixes the following vulnerabilities:
> - wnpa-sec-2026-150 / CVE-2026-152845: XMPP dissector memory leak
> - wnpa-sec-2026-151 / CVE-2026-152844: TCPCL dissector crash
> - wnpa-sec-2026-152 / CVE-2026-152843: multiple dissector crashes
> - wnpa-sec-2026-153 / CVE-2026-152842: multiple dissector hangs and
>   memory leaks
> - wnpa-sec-2026-154 / CVE-2026-152841: TTL file parser memory
>   exhaustion
> - wnpa-sec-2026-155 / CVE-2026-152840: multiple dissector crashes
> - wnpa-sec-2026-156 / CVE-2026-152839: multiple dissector crashes
> - wnpa-sec-2026-157 / CVE-2026-152838: multiple dissector crashes and
>   infinite loops
> - wnpa-sec-2026-158 / CVE-2026-152836: multiple dissector memory leaks
>   and exhaustion
> - wnpa-sec-2026-159 / CVE-2026-152837: multiple dissector crashes
> - wnpa-sec-2026-160 / CVE-2026-152830: multiple dissector crashes
> - wnpa-sec-2026-161 / CVE-2026-152834: ESP dissector crash
> - wnpa-sec-2026-162 / CVE-2026-152835: multiple dissector infinite
>   loops
> - wnpa-sec-2026-163 / CVE-2026-152833: SPDY and IMF dissector crashes
> - wnpa-sec-2026-164 / CVE-2026-152832: SMPP dissector infinite loop
> - wnpa-sec-2026-165 / CVE-2026-152831: Export Objects dialog "Preview"
>   could execute code
> - wnpa-sec-2026-166 / CVE-2026-153957: Capture File Properties dialog
>   could leak NTLM credentials on Windows
> 
> Wireshark 5.0 dropped Qt5 support: the GUI now requires Qt6 >= 6.2 and
> the USE_qt6 option is gone. So switch BR2_PACKAGE_WIRESHARK_GUI to
> Qt6, depending on BR2_PACKAGE_QT6 and selecting the Qt6 modules
> required by find_package(Qt6) (Core, Concurrent, Gui, Network,
> PrintSupport, Svg, Widgets, Multimedia) plus host linguist tools for
> LinguistTools.
> 
> Wireshark 5.0 also requires C17 and C++17 (it was C11 before), so it
> now needs gcc >= 8 for the target and for the host, that builds the
> lemon parser generator with the same C standard.
> 
> Also handle the options added with 5.0.0:
> - ENABLE_AMRWB: AMR-WB codec support through opencore-amr
> - ENABLE_CPUINFO: CPU detection through cpuinfo
> - ENABLE_SOFTWARE_UPDATE: disable it, it would query PackageKit over
>   D-Bus for updates, which makes no sense on Buildroot systems
> 
> This version includes <fenv.h> unconditionally in epan/asn1.c, that is
> not provided by uClibc-ng on ARM, so add a local patch pending upstream
> to check the ldexp() result instead of using <fenv.h>.
> 
> README.md hash changed due to a typo fix ("Pipline" -> "Pipeline").
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to 2026.11.x. Thanks

> ---
> v2 -> v3:
> - bump to version 5.0.1 (security fixes)
> - add gcc >= 8 and host gcc >= 8 dependencies, since 5.0 requires
>   C17/C++17 (found with test-pkg on bootlin-aarch64-glibc-old, gcc 6)
> 
> v1 -> v2:
> - update the local patch to the version now in the upstream merge
>   request, that checks the ldexp() result instead of making <fenv.h>
>   optional, as suggested by Guy Harris
> ---
>  ...ldexp-result-instead-of-using-fenv.h.patch | 103 ++++++++++++++++++
>  package/wireshark/Config.in                   |  43 ++++----
>  package/wireshark/wireshark.hash              |   8 +-
>  package/wireshark/wireshark.mk                |  21 +++-
>  4 files changed, 147 insertions(+), 28 deletions(-)
>  create mode 100644 package/wireshark/0001-asn1-Check-the-ldexp-result-instead-of-using-fenv.h.patch
> 
> diff --git a/package/wireshark/0001-asn1-Check-the-ldexp-result-instead-of-using-fenv.h.patch b/package/wireshark/0001-asn1-Check-the-ldexp-result-instead-of-using-fenv.h.patch
> new file mode 100644
> index 0000000000..e004471c36
> --- /dev/null
> +++ b/package/wireshark/0001-asn1-Check-the-ldexp-result-instead-of-using-fenv.h.patch
> @@ -0,0 +1,103 @@
> +From 8e09b2ae46c75a43578be85cbf18535e50562ec8 Mon Sep 17 00:00:00 2001
> +From: Giulio Benetti <giulio.benetti@benettiengineering.com>
> +Date: Thu, 10 Dec 2026 19:03:40 +0100
> +Subject: [PATCH] asn1: Check the ldexp() result instead of using <fenv.h>
> +
> +Commit 05940086 ("asn1: Use errno and expert items instead of
> +DISSECTOR_ASSERT for get real") added an unconditional include of
> +<fenv.h> to check for overflow and underflow in asn1_get_real().
> +<fenv.h> is not available on every C library: for example uClibc-ng
> +doesn't provide it on ARM, so the build fails with:
> +
> +  epan/asn1.c:20:10: fatal error: fenv.h: No such file or directory
> +
> +S * N is always finite, so ldexp() overflows to +/-HUGE_VAL and
> +underflows completely to (signed) zero. Checking the result therefore
> +detects the same overflows and complete underflows as the floating
> +point exception flags, is cheaper, and doesn't depend on errno, which
> +ldexp() sets on some C libraries and not on others.
> +
> +The only behaviour change is partial underflow: a non-zero subnormal
> +result that is inexact used to be reported as ERANGE and is now
> +accepted as a valid REAL, since the value is representable, just with
> +reduced precision.
> +
> +So drop <fenv.h>, the STDC FENV_ACCESS pragma, the MSVC float_control
> +and fenv_access pragmas and the errno check, and check the ldexp()
> +result only.
> +
> +Suggested-by: Guy Harris <gharris@sonic.net>
> +Assisted-by: Claude Fable 5.2
> +Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> +Upstream: https://gitlab.com/wireshark/wireshark/-/merge_requests/28797
> +---
> + epan/asn1.c | 32 +++++---------------------------
> + 1 file changed, 5 insertions(+), 27 deletions(-)
> +
> +diff --git a/epan/asn1.c b/epan/asn1.c
> +index a24b803..10e0610 100644
> +--- a/epan/asn1.c
> ++++ b/epan/asn1.c
> +@@ -17,7 +17,6 @@
> + #include <stdlib.h>
> + #include <math.h>
> + #include <errno.h>
> +-#include <fenv.h>
> + 
> + #include <epan/packet.h>
> + #include <wsutil/pint.h>
> +@@ -198,13 +197,6 @@ asn1_get_overflow(uint8_t first_octet, int S) {
> +   }
> + }
> + 
> +-#ifdef _MSC_VER
> +-/* MSVC way of turning on floating point exceptions. */
> +-#pragma float_control(precise, on, push)
> +-#pragma float_control(except, on)
> +-#pragma fenv_access(on)
> +-#endif
> +-
> + double asn1_get_real(const uint8_t *real_ptr, int len, int *err) {
> +   uint8_t octet;
> +   const uint8_t *p;
> +@@ -348,24 +340,14 @@ double asn1_get_real(const uint8_t *real_ptr, int len, int *err) {
> +       val = S * HUGE_VAL;
> +       *err = ERANGE;
> +     } else {
> +-#ifndef _MSC_VER
> +-      /* According to the C standard (7.6.1), #pragma STDC FENV_ACCESS ON can
> +-       * appear at the start of a compound statement (i.e., here), and then
> +-       * it is restored to its previous state. GCC doesn't support the pragma
> +-       * and will warn about an unknown pragma. Luckily it doesn't need it
> +-       * either, but some compilers might. */
> +-      DIAG_OFF(unknown-pragmas)
> +-      #pragma STDC FENV_ACCESS ON
> +-#endif
> +-      errno = 0;
> +-      feclearexcept(FE_ALL_EXCEPT);
> ++      /* S * N is always finite, so ldexp() overflows to +/-HUGE_VAL and
> ++       * underflows completely to (signed) zero. Check the result rather
> ++       * than errno or the floating point exception flags: ldexp() may or
> ++       * may not set errno, and <fenv.h> isn't available everywhere. */
> +       val = ldexp((double) S * N, exp);
> +-      if (errno || fetestexcept(FE_OVERFLOW | FE_UNDERFLOW)) {
> ++      if (isinf(val) || (N != 0 && val == 0)) {
> +         *err = ERANGE;
> +       }
> +-#ifndef _MSC_VER
> +-      DIAG_ON(unknown-pragmas)
> +-#endif
> +     }
> +   } else if (octet & 0x40) {  /* SpecialRealValue */
> +     switch (octet & 0x3F) {
> +@@ -398,10 +380,6 @@ double asn1_get_real(const uint8_t *real_ptr, int len, int *err) {
> +   return val;
> + }
> + 
> +-#ifdef _MSC_VER
> +-#pragma float_control(pop)
> +-#endif
> +-
> + /*
> +  * Editor modelines  -  https://www.wireshark.org/tools/modelines.html
> +  *
> diff --git a/package/wireshark/Config.in b/package/wireshark/Config.in
> index 894e629b1a..16c1336653 100644
> --- a/package/wireshark/Config.in
> +++ b/package/wireshark/Config.in
> @@ -6,6 +6,8 @@ config BR2_PACKAGE_WIRESHARK
>  	depends on BR2_USE_WCHAR # glib2
>  	depends on BR2_TOOLCHAIN_HAS_THREADS # glib2
>  	depends on BR2_INSTALL_LIBSTDCPP
> +	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_8 # C17, C++17
> +	depends on BR2_HOST_GCC_AT_LEAST_8 # C17 (lemon)
>  	select BR2_PACKAGE_C_ARES
>  	select BR2_PACKAGE_LIBPCAP
>  	select BR2_PACKAGE_LIBGCRYPT
> @@ -21,33 +23,32 @@ config BR2_PACKAGE_WIRESHARK
>  if BR2_PACKAGE_WIRESHARK
>  
>  config BR2_PACKAGE_WIRESHARK_GUI
> -	bool "Qt5 GUI"
> +	bool "Qt6 GUI"
>  	default y
> -	depends on BR2_INSTALL_LIBSTDCPP # qt5
> -	depends on BR2_HOST_GCC_AT_LEAST_5 # qt5
> -	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # qt5
> -	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_5 # qt5
> -	depends on BR2_PACKAGE_HAS_UDEV # qt5 input
> -	select BR2_PACKAGE_QT5
> -	select BR2_PACKAGE_QT5BASE_FONTCONFIG # runtime
> -	select BR2_PACKAGE_QT5BASE_PNG # runtime
> -	select BR2_PACKAGE_QT5BASE_WIDGETS
> -	select BR2_PACKAGE_QT5MULTIMEDIA
> -	select BR2_PACKAGE_QT5SVG
> -	select BR2_PACKAGE_QT5TOOLS
> -	select BR2_PACKAGE_QT5TOOLS_LINGUIST_TOOLS
> +	depends on BR2_PACKAGE_QT6
> +	select BR2_PACKAGE_HOST_QT6TOOLS
> +	select BR2_PACKAGE_HOST_QT6TOOLS_LINGUIST_TOOLS
> +	select BR2_PACKAGE_QT6BASE
> +	select BR2_PACKAGE_QT6BASE_CONCURRENT
> +	select BR2_PACKAGE_QT6BASE_FONTCONFIG # runtime
> +	select BR2_PACKAGE_QT6BASE_GUI
> +	select BR2_PACKAGE_QT6BASE_NETWORK
> +	select BR2_PACKAGE_QT6BASE_PNG # runtime
> +	select BR2_PACKAGE_QT6BASE_PRINTSUPPORT
> +	select BR2_PACKAGE_QT6BASE_WIDGETS
> +	select BR2_PACKAGE_QT6MULTIMEDIA
> +	select BR2_PACKAGE_QT6SVG
>  	help
> -	  Enable Qt5 GUI
> +	  Enable Qt6 GUI
>  
> -comment "Qt5 GUI needs a udev /dev management and a toolchain w/ C++, NPTL, host gcc >= 5.0, gcc >= 5.0"
> -	depends on !BR2_PACKAGE_HAS_UDEV || !BR2_INSTALL_LIBSTDCPP || \
> -		!BR2_TOOLCHAIN_HAS_THREADS_NPTL || !BR2_TOOLCHAIN_GCC_AT_LEAST_5 || \
> -		!BR2_HOST_GCC_AT_LEAST_5
> +comment "Qt6 GUI needs Qt6"
> +	depends on !BR2_PACKAGE_QT6
>  
>  endif # BR2_PACKAGE_WIRESHARK
>  
> -comment "wireshark needs a toolchain w/ wchar, threads, dynamic library, C++"
> +comment "wireshark needs a toolchain w/ wchar, threads, dynamic library, C++, gcc >= 8, host gcc >= 8"
>  	depends on BR2_PACKAGE_LIBGPG_ERROR_ARCH_SUPPORTS
>  	depends on BR2_USE_MMU
>  	depends on !BR2_USE_WCHAR || !BR2_TOOLCHAIN_HAS_THREADS || \
> -		BR2_STATIC_LIBS || !BR2_INSTALL_LIBSTDCPP
> +		BR2_STATIC_LIBS || !BR2_INSTALL_LIBSTDCPP || \
> +		!BR2_TOOLCHAIN_GCC_AT_LEAST_8 || !BR2_HOST_GCC_AT_LEAST_8
> diff --git a/package/wireshark/wireshark.hash b/package/wireshark/wireshark.hash
> index ee16b33273..8a197b9101 100644
> --- a/package/wireshark/wireshark.hash
> +++ b/package/wireshark/wireshark.hash
> @@ -1,7 +1,7 @@
> -# From https://www.wireshark.org/download/src/all-versions/SIGNATURES-4.6.10.txt
> -sha1  526f19be64b6d19676d0cbad5ecb03a1f5a43a7d  wireshark-4.6.10.tar.xz
> -sha256  268f41bdf8acee561b670217cf6ea74cf9e779477543e59f92f1cd00294a03dd  wireshark-4.6.10.tar.xz
> +# From https://www.wireshark.org/download/src/all-versions/SIGNATURES-5.0.1.txt
> +sha1  b3c52faa9082459e91e119844fe94cd04e32411a  wireshark-5.0.1.tar.xz
> +sha256  5be0b0432a0d9db9a178d71ac3f58b7fc6b53471bfcbdd18be93d4caf79aa251  wireshark-5.0.1.tar.xz
>  
>  # Locally calculated
>  sha256  edaef632cbb643e4e7a221717a6c441a4c1a7c918e6e4d56debc3d8739b233f6  COPYING
> -sha256  39887d884b6473f5897c915ae8e9497e5bc2c1f6decec2ce820d5fd716d763cc  README.md
> +sha256  4fa734571eb7e326f7bdacb527ccf269f63021f94afd9aa67b16d7ca2f454075  README.md
> diff --git a/package/wireshark/wireshark.mk b/package/wireshark/wireshark.mk
> index 41688d3771..2c2b3613e3 100644
> --- a/package/wireshark/wireshark.mk
> +++ b/package/wireshark/wireshark.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -WIRESHARK_VERSION = 4.6.10
> +WIRESHARK_VERSION = 5.0.1
>  WIRESHARK_SOURCE = wireshark-$(WIRESHARK_VERSION).tar.xz
>  WIRESHARK_SITE = https://www.wireshark.org/download/src/all-versions
>  WIRESHARK_LICENSE = wireshark license
> @@ -26,6 +26,7 @@ WIRESHARK_CONF_OPTS = \
>  	-DENABLE_ILBC=OFF \
>  	-DENABLE_PCAP=ON \
>  	-DENABLE_SMI=OFF \
> +	-DENABLE_SOFTWARE_UPDATE=OFF \
>  	-DENABLE_WERROR=OFF \
>  	-DHAVE_C99_VSNPRINTF=ON \
>  	-DLEMON_C_COMPILER=$(HOSTCC_NOCCACHE)
> @@ -41,8 +42,8 @@ WIRESHARK_CONF_OPTS += -DENABLE_LTO=OFF
>  endif
>  
>  ifeq ($(BR2_PACKAGE_WIRESHARK_GUI),y)
> -WIRESHARK_CONF_OPTS += -DBUILD_wireshark=ON -DUSE_qt6=OFF
> -WIRESHARK_DEPENDENCIES += qt5base qt5multimedia qt5svg qt5tools
> +WIRESHARK_CONF_OPTS += -DBUILD_wireshark=ON
> +WIRESHARK_DEPENDENCIES += host-qt6tools qt6base qt6multimedia qt6svg
>  else
>  WIRESHARK_CONF_OPTS += -DBUILD_wireshark=OFF
>  endif
> @@ -54,6 +55,13 @@ else
>  WIRESHARK_CONF_OPTS += -DENABLE_BCG729=OFF
>  endif
>  
> +ifeq ($(BR2_PACKAGE_OPENCORE_AMR),y)
> +WIRESHARK_CONF_OPTS += -DENABLE_AMRWB=ON
> +WIRESHARK_DEPENDENCIES += opencore-amr
> +else
> +WIRESHARK_CONF_OPTS += -DENABLE_AMRWB=OFF
> +endif
> +
>  ifeq ($(BR2_PACKAGE_BROTLI),y)
>  WIRESHARK_CONF_OPTS += -DENABLE_BROTLI=ON
>  WIRESHARK_DEPENDENCIES += brotli
> @@ -61,6 +69,13 @@ else
>  WIRESHARK_CONF_OPTS += -DENABLE_BROTLI=OFF
>  endif
>  
> +ifeq ($(BR2_PACKAGE_CPUINFO),y)
> +WIRESHARK_CONF_OPTS += -DENABLE_CPUINFO=ON
> +WIRESHARK_DEPENDENCIES += cpuinfo
> +else
> +WIRESHARK_CONF_OPTS += -DENABLE_CPUINFO=OFF
> +endif
> +
>  ifeq ($(BR2_PACKAGE_GNUTLS),y)
>  WIRESHARK_CONF_OPTS += -DENABLE_GNUTLS=ON
>  WIRESHARK_DEPENDENCIES += gnutls
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
