Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63C5606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iHFo20Iq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LVe/oLd4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C517A60673;
	Sat, 19 Dec 2026 15:33:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k9EfxykSpl1W; Sat, 19 Dec 2026 15:33:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 171A960662
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797694382;
	b=FkJwbxLekok7B7xiWaSDhejhdwn/SDMuMmrtf/fyeVhySpL5VhjPrgKgybyfGtFJDq4p
	 LPZzZ9iAg+RHL378JBByAkgcVQpILknuPdnnBfohf/1r8hy206etmVV8N47UGiEpyLYCt
	 n0zvIXztjhTElArOgFEXIUQnE3+xlf4B4Ii+NTkV/v2etaUkc4YtaJA0YA40kqU8sGqQk
	 3BgVS9c2WMB5sFnD2mS3C8EotKNJEWLlqSlEC0MtOToHPq1Y0RMYDDpySay/U6fKO1UVY
	 EQwyD/ciNADminjLHErqZHEzhSwl0y2xXXlLpR7L64adfufoYMlBliVcV1LmRLqLR9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694382;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=HqjqErvFwIeI+Bs4+ndj/8tPwUWOmy4sRmX+54oSG8k=;
	b=IGvKVdbLCIJtV13gJdRlH8QPpU3cvpKk22rUbgccVjw34Sx76MGMa4uvs0HTYN6k5cQ3
	 E5fvZ/Z6l7a6fM6jtY6s0NTnU4qt4Bh5IUsuWJxANMi+zYg47XE8iz0AP8WrHMWx6DT3S
	 v2cwyzmfh2/fpEIkeEoEtzhVIgEsqYQriMPSie6qpC69I7O5f9tqfnlqYY13wy8HGCAa4
	 TTNyAERPK4ARi/HnQVPZOTd5RGP9M/RFjE98yIKG276jLX8GAvLgkV+cjEcpP7WvhIeox
	 UPYc2lMkMycx3IXTJ7yKGsUSj4JQ0DsrOtZ5TuwPg6p5ZD+9P9n2mJFSZX37jxAfi2w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="LVe/oLd4";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797694382;
	bh=HqjqErvFwIeI+Bs4+ndj/8tPwUWOmy4sRmX+54oSG8k=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=iHFo20IqYcK+swt38W8pl24RS3UMZgOmWRSDNjm9tb1eJUxo+xnqm0zhRBqkWvJ8+
	 LLAHVu817bWf5DA/WprUDR6b6g6Is02BaoajyS/GYWHoVQucW5iqxzShv+KJzQ8hxB
	 l2LFH1Yo6c59D3Jp+psUf8w4/x4umdjLZsByBPN3fPXOlBkxeP/j+RXjVmuXiBN6uQ
	 8Qx8Vma2u6ynPMJRy1sfiQY/znndJu4sHoycoS+kFS3Xg25AmPYZjmTCyDqwUtNrdR
	 HG+fuIR4XdT2xMZD40hNuVNJEbPhFsXGM0ASvI0CWwE1IXhySKYw/JI4abEC/YksFX
	 Px+nhz+VuVPnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 171A960662;
	Sat, 19 Dec 2026 15:33:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 43CEE6C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 41C7360667
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F8H0uYV1HAhi for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:32:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B85CE60648
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=LVe/oLd4
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B85CE60648
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:55 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ewQXxvTI0W4WdewQXxOEel; Sat, 19 Dec 2026 16:32:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797694373; bh=07Xz+KZGlw97guEy7zwZMuJlOpN1qM5/htp+WfldpZU=;
 h=From:To:Subject:Date:MIME-Version;
 b=LVe/oLd4uqxlNdAOJQ/XuH+Lcpt6b4JOeuOJE3SrLV5fjXCKFAk+qZVIwRLk5VMjn
 mPSgOu5GT2LWr7SMgz5vXt616F+tOUVoH4891vR+guOQRLi5TBq1BLLVNAs3xtK9Mz
 5IN0vycZ8JL3UwkIsHAGhxWwI1M6fkBNkKa9jS1LIxeTxNy+XxC0s8fz69S4LLR57S
 eE6fwPFaAQFyYi/zFrTUkp4kjX+xCZmwrQBF9Yz1pbrn3069F0wiTuV4cBFGuKPtqC
 /ebGOIyEwpqneXPhdKqG9DFAPIiMUx+eRBuawI0O6tApSNSPf6UahUwCnokKCQcxro
 LqsXs0SR8grlw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 16:32:31 +0100
Message-ID: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMNwhfrVCJ8rYq9G2j8GnA6PAwlIWWSvWNCIZ0Wce/iL9Sew60jx2nZ73NSG21ZsVZgSosTI14BlZxCVZqZiVi96pUukrP4VDu3OM0rY+dQki+0OAdb2
 sGp90EJ5ORm6yKnoee/kVfWAIDd6OzrHTyu0g8y27P6MSvjkJwTT3S036g6CnIbC7tJinUqWCKOFprFpkXO1GdtgsfhQnbBHcnqzBu7Zjnyz7dqJhX+fmFcs
Subject: [Buildroot] [PATCH v3 00/15] Fix autobuilder failures of 10 packages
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes build failures found by the autobuilders in 10
packages, plus some problems noticed while working on them:
- patch 13 fixes a data corruption in a sema-linux driver
- patch 14 fixes the build of llama-cpp with the tools enabled
- patch 15 adds a missing optional dependency to sane-backends

It replaces both previous series:
https://patchwork.buildroot.org/project/buildroot/list/?series=2676&state=*
https://patchwork.buildroot.org/project/buildroot/list/?series=2678&state=*

v2 only contained the sema-linux patches, so for all the others this is
the second version.

All the package patches now have an upstream link. The ones for lldpd,
dovecot and sane-backends are already merged upstream, the others have
been submitted.

The patches for different packages are independent of each other.

Changes v2 -> v3:
- send all the patches again as a single series
- add the upstream links to the package patches
- lldpd: use the commit merged upstream
- rebase on master

Changes v1 -> v2:
- sema-linux: convert the patched file to LF line endings, because CRLF
  ones got lost on the way to Patchwork

Giulio Benetti (15):
  package/tcl: fix build when libxcrypt is installed first
  package/libva: fix build with BR2_SSP_ALL and without PIC/PIE
  package/e2fsprogs: fix fuse2fs build with uClibc-ng
  package/oath-toolkit: fix build with static libraries and linux-pam
  package/sane-backends: fix gphoto2 build with C23
  package/llama-cpp: fix build without tools
  package/lldpd: fix build with kernel headers >= 7.0
  package/dovecot: fix build with Lua 5.5
  package/emlog: fix build with Linux >= 7.1
  package/sema-linux: fix build with Linux >= 7.2
  package/sema-linux: fix build on 32-bit architectures
  package/sema-linux: enable the MFD core in the kernel
  package/sema-linux: fix data corruption in the secure nvmem driver
  package/llama-cpp: fix build with tools enabled
  package/sane-backends: add optional libgphoto2 dependency

 ...b-lua-Support-Lua-5.5-state-creation.patch | 55 ++++++++++++
 ...ude-sys-xattr.h-before-linux-xattr.h.patch | 49 +++++++++++
 ...-fix-build-with-a-64-bit-inode-i_ino.patch | 86 +++++++++++++++++++
 ...d-check-for-version-script-with-fPIC.patch | 40 +++++++++
 package/llama-cpp/Config.in                   |  4 +-
 package/llama-cpp/llama-cpp.hash              |  1 +
 package/llama-cpp/llama-cpp.mk                | 20 ++++-
 ...lude-limits.h-for-SCHAR_MAX-on-Linux.patch | 32 +++++++
 ...oath-drop-support-for-static-modules.patch | 69 +++++++++++++++
 ...ix-build-failure-with-GCC-16-and-C23.patch | 34 ++++++++
 package/sane-backends/Config.in               |  4 +-
 package/sane-backends/sane-backends.mk        |  8 ++
 ...vmem-sec-replace-strncpy-with-memcpy.patch | 34 ++++++++
 ...use-div_u64-for-the-64-bit-divisions.patch | 74 ++++++++++++++++
 ...vmem-sec-fix-the-last-chunk-of-a-wri.patch | 33 +++++++
 package/sema-linux/sema-linux.mk              | 10 +++
 ...undled-minizip-crypt.h-in-tclZipfs.c.patch | 42 +++++++++
 17 files changed, 590 insertions(+), 5 deletions(-)
 create mode 100644 package/dovecot/0003-lib-lua-Support-Lua-5.5-state-creation.patch
 create mode 100644 package/e2fsprogs/0001-fuse2fs-include-sys-xattr.h-before-linux-xattr.h.patch
 create mode 100644 package/emlog/0003-emlog-fix-build-with-a-64-bit-inode-i_ino.patch
 create mode 100644 package/libva/0001-va-meson.build-check-for-version-script-with-fPIC.patch
 create mode 100644 package/lldpd/0001-daemon-include-limits.h-for-SCHAR_MAX-on-Linux.patch
 create mode 100644 package/oath-toolkit/0001-pam_oath-drop-support-for-static-modules.patch
 create mode 100644 package/sane-backends/0002-gphoto2.c-Fix-build-failure-with-GCC-16-and-C23.patch
 create mode 100644 package/sema-linux/0001-driver-adl-bmc-nvmem-sec-replace-strncpy-with-memcpy.patch
 create mode 100644 package/sema-linux/0002-driver-use-div_u64-for-the-64-bit-divisions.patch
 create mode 100644 package/sema-linux/0003-driver-adl-bmc-nvmem-sec-fix-the-last-chunk-of-a-wri.patch
 create mode 100644 package/tcl/0001-unix-use-the-bundled-minizip-crypt.h-in-tclZipfs.c.patch

-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
