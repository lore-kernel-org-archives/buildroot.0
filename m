Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5047606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 22:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hrysAVE6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=irwtNaoj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B47CE40478;
	Sun, 27 Dec 2026 22:37:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I2Ur3J5Nmyjy; Sun, 27 Dec 2026 22:37:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9501840505
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798411034;
	b=iXDwWtMg5ooMa1xB/81a5yxH5vlICAZKtjpn23yYUH+BMGmHj8+hyb7fiZuJSV3BCNuV
	 OHf/+NLa9xnXMzDQB3yh4kdavlThOLKwv1KVIelvju7+Y4Z5ywqM/Sr+HW3awJzS7PIf9
	 P3EdQ/f1tf3RH87CMms9YNyqjPORHz0RhHaf7mHkZEF/AmOE4ALZQW1PgZl1zuqPTgotn
	 z4hlG0emUCde7//tKLojJ9TCS/BBri+txKG7V1WdODCHmBnoy5sMDAOIej83gvFeoXF4I
	 eFs9WQzniWJSlY0DsrVMYFQeGMoQrGHIP386sMr0hDRitLMEor+0CxQYlh/EUGpd0zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798411034;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=YxucBa38GXSvEBcsP/lSdts0nkGHA2eBPJEILymq598=;
	b=RddnmFxIX2PtEw1Zhz7nQpi3sptAxxLX/RtGLd346JvF0nvkW8B1OX2F/Q/r3FX/ymTL
	 jDbcryB56qGWRUQwDnzD0U1hc43GSsiC4QsV90Pk7S02lU3qQelTxbsxn+XwkO+zQeYDg
	 Aziry3r2lS5xc+nJDCIxMMHKgeOIvfsJXuKaZ1FmwxI5lRdtKd1plqnl+tsTxmranYle8
	 jOsJJScfbYNZoHrB++qvs/w2njAbG0ZVIsSQZddGTDUq3wSCj96deo47JnUjO6cOiWvw9
	 8O0CW/X/x8FVt6TeI4EcRnPncci35vkK2c3MouVzByal9J91NrpZ5qf2rG8CpNfdgng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798411034;
	bh=YxucBa38GXSvEBcsP/lSdts0nkGHA2eBPJEILymq598=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=hrysAVE6giHYj4k4yy+LzgHyze+hMSOwtrYOYxeVpOWEiTn1rSsMwe71twJOL6TJc
	 NYphHAlVA2pzy7G2qROrN3UGEQ4az9t4aLC04QXsNArk1xG48z9gjANVb2zC0fFA5m
	 q+ZHbkl+/o9ygFsA6g3PLEY2bBchBWs9TCnmUu0as5lpzh4BL0qQDsa4Bq/xkivqQm
	 VCw+ZnQw9LdSi3gUR761C7nm6/+rUqEpXenfawwm+NJ1oD/AdpXts1SAX1uAZuDxmP
	 4DMLNsFhd6TiSTIUtj6WPurBv8S8zVx6MK9ts0wD6AJr00HdIN48zaEasAVDC0+brT
	 XO3HFqAFRS0yw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9501840505;
	Sun, 27 Dec 2026 22:37:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E183A0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:37:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5F8406060B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:37:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id esPBJQrTrNbg for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 22:37:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D638B605D9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52a; helo=mail-ed1-x52a.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=irwtNaoj
Received: from mail-ed1-x52a.google.com (mail-ed1-x52a.google.com
 [IPv6:2a00:1450:4864:20::52a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D638B605D9
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:37:11 +0000 (UTC)
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6d9f4089debso1986162a12.3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798411030; x=1799015830; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HDUr/vKYQk1FOSkqyu95lqek69LlcreiD7WzfBFOiJE=;
 b=irwtNaojhoKs3bhDUue4uKTOl3btkzECLs5Xgu/qAj71z9Ve241G4DUnNMjK9sjcmB
 Q0eOF77pKttnkZB6F2vDeca4QPK3gLvpEGWaGIeUDDzrEMx0NS4J0ITrBnqY37ijoFAf
 BVCeL4Le9Kivbkd5GE2ia5sL0IXvXPRWnWyvV0nSuDqM9cy5rV1w1fnA33W4LoyVmpGR
 gqh0CUpkPPdvbJT8XRjx5uTreFmTfTePG22h+4qQDeyi4kvn9T9fVWwzCvNPQ4/o6UW2
 friDs9ykkIS0sEXtVtxYf7SYyghzKIEZVitX/bfkrLPz7W0l6aIkezDsMExaJ33f7cPm
 yVbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798411030; x=1799015830;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HDUr/vKYQk1FOSkqyu95lqek69LlcreiD7WzfBFOiJE=;
 b=fY656PGgkuTpqxsAcUWAWzW55sR+YPHI4V8M7rdXSK6oAQVBIZX+B/bEMh4liS3IOh
 bu3Lax69N3/Un22klV2bZBjd9DNZGBXQrwJZMts883N56BvvJWdnMR1gAcaM+lRrQqFc
 vPUzcAEip0dTzvqhw2LqlVN/u4a5mn1h+Q8khpVs7301nkQUCzQGNCywr11fYST+8pEP
 31IbHE6LXvQxbwA08AhLgLNn+zGnDSWi0tia6FnpZch/Ea5x3lnH6tQG2xqTnaiMV3Rw
 ruvcq40XsY5kJHObSEdTmtRfhwW1WkQ2mnFrZICot9xi3212SF+eiE7dq37enmsX602D
 Pz1Q==
X-Gm-Message-State: AB4q+uEx07ztdp6x78+m/HLbgcbiSBHWMmGd+u4nOTtJrGQhNNf+l3jM
 bitnyMfc4Vs70PeLmf25nje3LyDaZD4Cb6Tj104f+XWQCTrdB6FljfC5UeISRw==
X-Gm-Gg: AZFdTZdQhJTBxclJPEn/bRcW0rc2h+DnPn0A1osSyVaGpZNjWcHmzvT609LTe3n6I4f
 kOga0VPDsOP/9gJwMP5zBwA8i8OyBBPurj+5dTot+QPoYIIFjuTZnjw/kcwDMEOj1pQCA06cuDY
 pHy5dZGvJgwAipja4H4eGtp+g9/Z0FQzhURw00qN1hQT5X7nVFaJFwPb8H6FO3F7smu5XOAD8UB
 afFtUY1hTXOiahFZ2ANsWUb5hJRypbPpGVJQxEnFlyDU1q0hDVEMhdibNlifB4nXV6/9Xg/0TUj
 nz2RC7iK4jyReeW7rK95w3l55XI9nHexasT416B5MPL4Gk+jBJF1/0+By5YmuMTsjRqfOUj9TWs
 5WlQDv8cwxFK/lRvk5Sc341IdZNql+evhKnPNuHrjYB1YjBrNc2fbTyli4fm7EKCivhIl99YTaD
 Q+zwUXdVXCMDz4xEryhH3FI1cO6iXXsIXj25lnmucvQACk348RaUxXGJQKKj0ikjEkI8vcWmObj
 z5e6rJq2L+QwQGxs6R0HHoXveQVi+mgyNeWUmtPSjA90LKQaOFf2+ePYkbikzolKXxrRuhA1+nu
 hKmSS1iaplrnIe6EBRtfBNYGpy8xNg6aAOoWFJ+4c6tff61b9RXgYU611QX4heLkCS4DTRiJjYk
 nmgxgeYe9JDDP/yeKz2Om7XB5AqgAVQ==
X-Received: by 2002:a05:6402:450f:b0:6d2:2776:d71b with SMTP id
 4fb4d7f45d1cf-6d2ffda1663mr9337455a12.29.1798411029273; 
 Sun, 27 Dec 2026 14:37:09 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce4453c4acsm7198725a12.19.2026.12.27.14.37.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 14:37:08 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Sun, 27 Dec 2026 23:37:07 +0100
Message-Id: <20261227223708.2207390-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/2] package/openmpi: only enable on 64-bit
 architectures
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Julien Olivain <ju.o@free.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Open MPI 4.1 fails to build on 32-bit targets with GCC >= 14, and its
ROMIO is broken there anyway, as MPI_Offset and ADIO_Offset have
different sizes. Upstream no longer supports 32-bit builds, and 5.0
refuses them, so only enable it on 64-bit architectures, excluding
MIPS n32.

Affects all maintenance branches.

Fixes:
https://autobuild.buildroot.org/results/7ef87e57a460c1ea2ffb4fde6c142d25b6dce5a9
https://autobuild.buildroot.org/results/c2683f563e1b85339dfca6338cceb9696d17ae6f
https://autobuild.buildroot.org/results/69cf754b3e383aae40a38d437db48b32baf726ee
https://autobuild.buildroot.org/results/2c846c82b7dd6d005bc3985ae318e72fc822bb18

Fixes: 366e7f1ecb4343ef8b18aef2a11c49055cc89abe ("package/openmpi: bump to version 4.0.0")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
  - split the 64-bit dependency out of the version bump, so it can be
    backported to the maintenance branches (suggested by Thomas)
  - move BR2_USE_MMU and BR2_TOOLCHAIN_HAS_ATOMIC under
    BR2_PACKAGE_OPENMPI_ARCH_SUPPORTS, and use it in boost-mpi
    (suggested by Thomas)

 package/boost/Config.in                      |  8 +--
 package/openmpi/Config.in                    | 18 ++++---
 package/openmpi/openmpi-mips32-fortran.cache | 52 --------------------
 package/openmpi/openmpi.mk                   |  4 +-
 4 files changed, 13 insertions(+), 69 deletions(-)
 delete mode 100644 package/openmpi/openmpi-mips32-fortran.cache

diff --git a/package/boost/Config.in b/package/boost/Config.in
index 455fef4e5b..9d0e13abe6 100644
--- a/package/boost/Config.in
+++ b/package/boost/Config.in
@@ -270,11 +270,9 @@ comment "boost-math needs a toolchain w/ gcc >= 5.0"
 
 config BR2_PACKAGE_BOOST_MPI
 	bool "boost-mpi"
-	depends on BR2_USE_MMU # openmpi
-	depends on BR2_TOOLCHAIN_HAS_ATOMIC # openmpi
+	depends on BR2_PACKAGE_OPENMPI_ARCH_SUPPORTS # openmpi
 	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # openmpi
 	depends on !BR2_STATIC_LIBS # openmpi
-	depends on !BR2_sparc # openmpi
 	select BR2_PACKAGE_BOOST_SERIALIZATION
 	select BR2_PACKAGE_OPENMPI
 	help
@@ -282,9 +280,7 @@ config BR2_PACKAGE_BOOST_MPI
 	  distributed-memory parallel application programming.
 
 comment "boost-mpi needs a toolchain w/ dynamic library, NPTL"
-	depends on BR2_USE_MMU
-	depends on BR2_TOOLCHAIN_HAS_ATOMIC
-	depends on !BR2_sparc
+	depends on BR2_PACKAGE_OPENMPI_ARCH_SUPPORTS
 	depends on BR2_STATIC_LIBS || !BR2_TOOLCHAIN_HAS_THREADS_NPTL
 
 config BR2_PACKAGE_BOOST_NOWIDE
diff --git a/package/openmpi/Config.in b/package/openmpi/Config.in
index e64eb81c3e..7e7fe66a4c 100644
--- a/package/openmpi/Config.in
+++ b/package/openmpi/Config.in
@@ -1,21 +1,23 @@
-comment "openmpi needs a toolchain w/ dynamic library, NPTL, wchar, C++"
-	depends on BR2_USE_MMU
+config BR2_PACKAGE_OPENMPI_ARCH_SUPPORTS
+	bool
+	# Open MPI is only built and tested by upstream on 64-bit
+	# architectures, and 32-bit support is dropped in 5.0
+	default y if BR2_ARCH_IS_64 && !BR2_MIPS_NABI32
+	depends on BR2_USE_MMU # fork()
 	depends on BR2_TOOLCHAIN_HAS_ATOMIC
-	depends on !BR2_sparc
+
+comment "openmpi needs a toolchain w/ dynamic library, NPTL, wchar, C++"
+	depends on BR2_PACKAGE_OPENMPI_ARCH_SUPPORTS
 	depends on BR2_STATIC_LIBS || !BR2_TOOLCHAIN_HAS_THREADS_NPTL \
 		|| !BR2_USE_WCHAR || !BR2_INSTALL_LIBSTDCPP
 
 config BR2_PACKAGE_OPENMPI
 	bool "openmpi"
-	depends on BR2_USE_MMU # fork()
+	depends on BR2_PACKAGE_OPENMPI_ARCH_SUPPORTS
 	depends on BR2_USE_WCHAR
-	depends on BR2_TOOLCHAIN_HAS_ATOMIC
 	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL
 	depends on BR2_INSTALL_LIBSTDCPP
 	depends on !BR2_STATIC_LIBS # dlfcn.h
-	# from the configure script: "Sparc v8 target is not supported
-	# in this release of Open MPI"
-	depends on !BR2_sparc
 	help
 	  A High Performance Message Passing Library.
 
diff --git a/package/openmpi/openmpi-mips32-fortran.cache b/package/openmpi/openmpi-mips32-fortran.cache
deleted file mode 100644
index 36f9f02bb8..0000000000
--- a/package/openmpi/openmpi-mips32-fortran.cache
+++ /dev/null
@@ -1,52 +0,0 @@
-ompi_cv_fortran_sizeof_CHARACTER=1
-ompi_cv_fortran_sizeof_LOGICAL=4
-ompi_cv_fortran_sizeof_LOGICALp1=1
-ompi_cv_fortran_sizeof_LOGICALp2=2
-ompi_cv_fortran_sizeof_LOGICALp4=4
-ompi_cv_fortran_sizeof_LOGICALp8=8
-ompi_cv_fortran_sizeof_INTEGER=4
-ompi_cv_fortran_sizeof_INTEGERp1=1
-ompi_cv_fortran_sizeof_INTEGERp2=2
-ompi_cv_fortran_sizeof_INTEGERp4=4
-ompi_cv_fortran_sizeof_INTEGERp8=8
-ompi_cv_fortran_sizeof_REAL=4
-ompi_cv_fortran_sizeof_REALp4=4
-ompi_cv_fortran_sizeof_REALp8=8
-ompi_cv_fortran_sizeof_DOUBLE_PRECISION=8
-ompi_cv_fortran_sizeof_COMPLEX=8
-ompi_cv_fortran_sizeof_COMPLEXp8=8
-ompi_cv_fortran_sizeof_COMPLEXp16=16
-ompi_cv_fortran_sizeof_DOUBLE_COMPLEX=16
-ompi_cv_fortran_alignment_CHARACTER=1
-ompi_cv_fortran_alignment_LOGICAL=4
-ompi_cv_fortran_alignment_LOGICALp1=1
-ompi_cv_fortran_alignment_LOGICALp2=2
-ompi_cv_fortran_alignment_LOGICALp4=4
-ompi_cv_fortran_alignment_LOGICALp8=8
-ompi_cv_fortran_alignment_INTEGER=4
-ompi_cv_fortran_alignment_INTEGERp1=1
-ompi_cv_fortran_alignment_INTEGERp2=2
-ompi_cv_fortran_alignment_INTEGERp4=4
-ompi_cv_fortran_alignment_INTEGERp8=8
-ompi_cv_fortran_alignment_REAL=4
-ompi_cv_fortran_alignment_REALp4=4
-ompi_cv_fortran_alignment_REALp8=8
-ompi_cv_fortran_alignment_DOUBLE_PRECISION=8
-ompi_cv_fortran_alignment_COMPLEX=4
-ompi_cv_fortran_alignment_COMPLEXp8=4
-ompi_cv_fortran_alignment_COMPLEXp16=8
-ompi_cv_fortran_alignment_DOUBLE_COMPLEX=8
-ompi_cv_fortran_kind_value_C_SIGNED_CHAR=1
-ompi_cv_fortran_kind_value_C_SHORT=2
-ompi_cv_fortran_kind_value_C_INT=4
-ompi_cv_fortran_kind_value_C_INT16_T=2
-ompi_cv_fortran_kind_value_C_INT32_T=4
-ompi_cv_fortran_kind_value_C_INT64_T=8
-ompi_cv_fortran_kind_value_C_LONG_LONG=8
-ompi_cv_fortran_kind_value_C_FLOAT=4
-ompi_cv_fortran_kind_value_C_FLOAT_COMPLEX=4
-ompi_cv_fortran_kind_value_C_DOUBLE=8
-ompi_cv_fortran_kind_value_C_DOUBLE_COMPLEX=8
-ompi_cv_fortran_true_value=1
-ompi_cv_fortran_sizeof_type_test_mpi_handle_=4
-ompi_cv_fortran_alignment_type_test_mpi_handle_=4
diff --git a/package/openmpi/openmpi.mk b/package/openmpi/openmpi.mk
index eab87b5987..fcb19fefbc 100644
--- a/package/openmpi/openmpi.mk
+++ b/package/openmpi/openmpi.mk
@@ -24,9 +24,7 @@ OPENMPI_CONF_OPTS = --without-ime
 # files for various architectures.
 
 ifeq ($(BR2_TOOLCHAIN_HAS_FORTRAN),y)
-ifeq ($(BR2_mips)$(BR2_mipsel),y)
-OPENMPI_FORTRAN_CONF_CACHE = package/openmpi/openmpi-mips32-fortran.cache
-else ifeq ($(BR2_mips64)$(BR2_mips64el),y)
+ifeq ($(BR2_mips64)$(BR2_mips64el),y)
 OPENMPI_FORTRAN_CONF_CACHE = package/openmpi/openmpi-mips64-fortran.cache
 endif
 endif
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
