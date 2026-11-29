Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A394606A31C
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 20:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nuc4qGCO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4CCEB80989;
	Sun, 29 Nov 2026 20:14:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bkxc632NI-rB; Sun, 29 Nov 2026 20:14:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7A98780859
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795983251;
	b=Yk8L2marMDp//4PBdur9QOpsQMtB6AuJlI6RM6D0A4/D9mxL2qG9qj2gU+u236wtMv6c
	 BiZJIj75DALLTnORbcUCJ0XdZuoB/hgAQJuN0xU0h3CUTyc3Hfa5Dij01m4x/iRxULGw1
	 qC6qtb/aZGFQ5spEWo5mORr1agwmEsR5FxJRy6xsjr+mVes3fvjEwdXdIgPBxzMz5Og1H
	 xr/LQ3GLD1o0RPCfqO6N4qEG5+p0iB+bvcYeTRuyvb0nBMpxjc6QH3ZCDdi5O1uacnVem
	 79LHZOzrT1yFb4VxSJS6M9WqT5Tbl+BB/BVWg5woOnr5gvLrEyql7xejiWcNzI+6Oxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795983251;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=yJ1dr7sum1ho5gav51XLDD/75lG/Run6U5zD3XLS7uk=;
	b=tU4a8wrxK8zh8IVPwZSsFVY9t/tiCDo4By+cwP619LrwJAjVrdMCmjaLivBYWZTl7xSQ
	 jXpdrpyPpuRlRICjYrG3bnJr/mrWoj2FY2qFWWyAPBWh4Hi0e0+MEvDgHdSMUpllobiZ/
	 qvXQHIe529imlREAsCoKFrXBJq2Ep4vmHTj4pp7NZcCmAlvklxesrwTygmCm9Troyvi8t
	 pe3Yw6ERjQRBSGv9XoMb/QY0kKXrEarFLyfMTuVpAOYxdHuZjhvjn+cBKPCqQLGGjWP0X
	 ZIEBa77M7rXfmByf8M5e6EtFg1YP5jkFLNVq73tJQYHlz5MSV9MZ4A+kZWxeFFJKlfA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795983251;
	bh=yJ1dr7sum1ho5gav51XLDD/75lG/Run6U5zD3XLS7uk=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nuc4qGCOerlriKWj1TWKuU3Kzy6N+lWPo8guKcfkeLqLtW9odkLAimK55DFRLRwFn
	 wG/zv65XlzzlDWIXWT+/GEagVE8rUGZVBRR89W6cGIJ++Een/HHjlruuz1ntSVBnbp
	 EXWHMzskdXcLlTMAYmvzMNon2s9SdIVJsm37G9sRi3UGHgPmeSLEgHZQFLF6oVNQk9
	 boU2X6A3zg0goyBXlXb7tOl1uuSAr2tZ2wYw64VSY/alyw3RBCVVXOuOINMPNpZkSW
	 GT8EIobgO4xDh4WukHchmOof9DRn9d1gbOkAI6lAzi7IUtBV73YaP7q4Uo50G6dW/5
	 WK/w4BopG8c0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A98780859;
	Sun, 29 Nov 2026 20:14:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5324A9C7
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 20:14:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 44E8F807E1
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 20:14:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zg53MSc4p6UZ for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 20:14:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C035880730
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.18;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C035880730
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 20:14:08 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1795983246; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:FzYlGmQQhIFIQ+mD1nMp0ajfVes9
 je1qf3PoVV38BrO7OHNcW8cUGOHeD/TKUlztmNnTz2tRugzW5YF6/a/A/+xMjJVpJbMD8keqKNe
 EIjjGvo6GbGlGHIRgfFvZafZ6lmGXY5ft6JsUiGaOrMsExcQMjWRjxFnV5ltpOrRl9SxsU2Hw9U
 VU6MVxeb000HItJOnPWaY9LCJcK9tTaFkYXch86Io8JeBAaLlEUskZ11IX1p+x1Svurh8hoINpK
 SA4rCeP3eI6My/6L9MTcwydz0eJa6Wrl81Bxtfxt1M2RUk4XhQF+4D/BnuY+8LBOn4C48q9MSe/
 6xh+TeHEBm5g6Q==;
Message-Instance: m=1; h=sha256: AaeBrB6HKOGeZJL1ZTq1txFDqVWW4LrCaWjpFSgIdRo=:
 Wvn1UW20eNlB8B88vAMRfpkMCmk2pDySkBkCrLBn5yw=, sha512:
 Eg2kHUaDbSLoVel/Y/b4t7m9JPyrEEHXPnH1ICrba5vxcYtgiCbhBpRwT6jwFBJdnEK03/2AMBhXHEPop5bQdw==:
 +NBTcvQMxTTS+5hWdFx6OxGFYWO5ZboizBiKAaoHoJ/TJe+ifKM/oSWpQpSUzwII+Gp2r+Nkzpc7maejQ6nNKA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MOzOw-1xqYDt0MOq-00Td8O; Sun, 29
 Nov 2026 21:14:01 +0100
To: buildroot@buildroot.org
Cc: Marcus Hoffmann <buildroot@bubu1.eu>, Norbert Lange <nolange79@gmail.com>,
 Sen Hastings <sen@hastings.org>, Fiona Klute <fiona.klute@gmx.de>
Date: Sun, 29 Nov 2026 21:13:50 +0100
Message-ID: <20261129201350.1163690-2-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129201350.1163690-1-fiona.klute@gmx.de>
References: <20261129201350.1163690-1-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:Is58cXc+DPdFPIxH2FM66uNHcXOLKqOH4b6G4rS6ZTN+YEbkyc8
 9c10e4GkEF9q3l0u99297vxIGVJDEK5yuBUc51DUHx50FnmdQFqkYXF/82vRxFH/laoh1oh
 WvNNjqfNPr7CS88c5TFAPctGT0iEQWMmcKC68u/CPdT2PGmuLNyHG58YIcQFqPsJI1G2296
 cZOzHEzbU53uU45zSrebQ==
UI-OutboundReport: notjunk:1;M01:P0:L1LNK0Eaj54=;+DmjlxoV7VwCmZYdcmOVQ1ymumF
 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
 +QAo5j0duCtE=
Subject: [Buildroot] [PATCH v2 2/2] support/testing: test_systemd: runtime
 test for systemd with musl libc
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Bleeding edge" toolchain is required because kernel headers for
"stable" are too old.

Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
---
Patch added in v2.

 support/testing/tests/init/test_systemd.py | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/support/testing/tests/init/test_systemd.py b/support/testing/tests/init/test_systemd.py
index 35d5031d86..4d30bc67ac 100644
--- a/support/testing/tests/init/test_systemd.py
+++ b/support/testing/tests/init/test_systemd.py
@@ -450,3 +450,17 @@ class TestInitSystemSystemdRoFullOverlayfsVarBackingFstab(
     def test_run(self):
         super().test_run()
         self.check_var_mounted()
+
+
+# gitlab-runner: medium
+class TestInitSystemSystemdMusl(InitSystemSystemdBase):
+    config = InitSystemSystemdBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_MUSL_BLEEDING_EDGE=y
+        BR2_SYSTEM_DHCP="eth0"
+        # BR2_TARGET_GENERIC_REMOUNT_ROOTFS_RW is not set
+        BR2_TARGET_ROOTFS_SQUASHFS=y
+        """
+
+    def test_run(self):
+        self.check_systemd("squashfs")
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
