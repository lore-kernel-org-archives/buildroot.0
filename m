Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548E2606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HxwKF7pM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Vvmk7z7l
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2BBB040AEB;
	Wed, 23 Dec 2026 11:17:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YzXbjjW9KGeZ; Wed, 23 Dec 2026 11:17:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7AFCA4062C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024665;
	b=SH+QKNIllJ/vQCLEvU3S13v2fKIaZBcQGDN0RA2z/uY2ZQEcJ0VQgn0u7lL43capNn/u
	 E8KEbBjEDcsz7eMZ3fQoc6U7t3LBx3iI4WzrPlVQVslTicGJ22v6wAFk8Ul5RuM7tI3EJ
	 n4tlMfNAjI6FrPpFlLf+M5qOBjsHufQ6Y32/oVmIrFxGVue7dmli28LVYBjtVQ60JE6a+
	 /gbJaKi91wSeEY7YROU5L5f6fgW3APGhTN4r6BEK0Jhoa4MD/qURt/l7uUaqgWeewr1Ef
	 Worcxfd07+okGSIzzelpi7caFkJZHwAooxN/vTdGYn+3d0kD1q3Alu7M4TfInTWDvGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024665;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=4KjmxPGFIBcd4+zMtm8RYJFRtS0PF4OoTzl7+l/aO7A=;
	b=U5pk1DWgLeZg/s8fMSxl1CT2wEeI8LWUO4mfBTmgyd4LTNH3X/Q8R+9KLaGArUUSlljc
	 woqnTZF2KG7BjBOvAVrWdRirkDS/yKPmVHA1kz/UHl6yyYYV2U56YQvfXgWB787BigZeJ
	 E9mftzATxOyeo8NYS7xc/shF0b6wrGFf1OFGtDLiZrzJ79kNOEjvOUqWK+29Ug/qCUHn/
	 lR7/PVPLrr61Cv7krYnILrNg6LtGx626EK1k0rmcUYqiwFw+jgqyZX3vTZgo87zy/nuhn
	 AKmw4XbATex0JvsElibzJi8j2DwznxJoCE9RfLsMbolAEomJPdF6XNfOPcK6I62iWQA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024665;
	bh=4KjmxPGFIBcd4+zMtm8RYJFRtS0PF4OoTzl7+l/aO7A=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HxwKF7pMUsO0OmeevBsXOsVxW/8tG7ymliAY94wHDM4nUDLTwF57rJZdazfwcKUJ5
	 /RzdWrinrtHoSLd/Gj8ajpxluzUU85oqodY1ChqUv57DxQZbJyuJrm26VLFL5FPvye
	 AaC7YtEFVlcDeVwOt9g6D3qAH4Mfyvdgd+jmuQTAAiDML5iGtPN0UBRPlVlDNmk+Ow
	 nPTXdHXtidIAgjjpKM9rLpxNVIeC+aADbloUcBtcQKR5wNWa0F+emBPGf0+ewCSh9B
	 NMQTqdx8KsO+dFpWpY76eYoXUfWrZOQ8rpIAr27nQ2IuBXBbFbagsNK5dg/uxNEeK0
	 HYfrcTlGliI+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7AFCA4062C;
	Wed, 23 Dec 2026 11:17:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 718BB352
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 62691401B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D7gr1eqvVdnu for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:17:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0B43140120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Vvmk7z7l
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0B43140120
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:40 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKLfxTeVDV5J9gKLixEgTy; Wed, 23 Dec 2026 12:17:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024658; bh=auD18J7OQQaoUpFTdLbPpSPBlK6yTQBZwX714v3GTVA=;
 h=From:To:Subject:Date:MIME-Version;
 b=Vvmk7z7llbFHOMaPHReS6tpGRHNrDseApK25vBOo7v+LjrUxzSo2nkZjQNlNnQSIB
 VN8PrUOQ54/m/hkFMEvo5PC18cpMI6XmnewtHOv3GuqTXZ9jDyQELVNhiMW0kvyhJ6
 pVw2U9SnyLYl5Cqev/EkI+pvjzZdNlBsIW4cTzp7W/cLLbn92KluBRheG74AEE7Vy1
 ZSfpcOPCua8YBQtEvveWICG8oKl1567JUubZELpZDqsf4itZd45isSXFzxfNtLFwZ7
 JBLhXDDOxKEtghT9CT4Ybia0sOg4WHT2exnb8VXwLBTkOpinF8oxlp81/CAouHtCmq
 CRpgruPEEQyPg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>
Date: Wed, 23 Dec 2026 12:17:28 +0100
Message-ID: <5239eeb1fa4d7a312a8c732f967bb632cb279449.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN0EU9PWKf4XgZgFPzcAvDsBWOGU6R7Z2yr4FI41vzE7V0CXZ9Fc4dsNkMBqjMxTOkedSrJkn4hxsNSBrve8JwOnq7bRmfvszHRcg3lArt1wyo9gnw/V
 TkGHKcglxp+OqF5MCTZe2NGFdM1DW0Jb/S3UyDgK202l+gh4ARAboT7DH/K2q2eoS1QeyYXr290U+v4bCznU52FvMoHtgYkxPBRlPZttjIvnf15PDHn1KbeH
 y+gVo5wX85W6n0drPoLBz+IDqL+B0hHfY2aFkXu2bT4=
Subject: [Buildroot] [PATCH 8/9] package/xvisor: fix AArch64 build with
 binutils 2.46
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The assembler no longer accepts the ThumbEE register names teecr32_el1
and teehbr32_el1. Use the equivalent generic system register encodings
for both assembly and inline assembly accesses.

Fixes:
https://autobuild.buildroot.org/results/2a77bc3c7d628c697e16d6ce8a323b2c21076226

Fixes: 101997e334ef ("package/binutils: add support for binutils 2.46.0")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-use-encodings-for-ThumbEE-registers.patch | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 package/xvisor/0004-arm64-use-encodings-for-ThumbEE-registers.patch

diff --git a/package/xvisor/0004-arm64-use-encodings-for-ThumbEE-registers.patch b/package/xvisor/0004-arm64-use-encodings-for-ThumbEE-registers.patch
new file mode 100644
index 0000000000..255c0c0fb5
--- /dev/null
+++ b/package/xvisor/0004-arm64-use-encodings-for-ThumbEE-registers.patch
@@ -0,0 +1,80 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 22 Dec 2026 20:44:16 +0100
+Subject: [PATCH] ARM64: use generic register names for the ThumbEE registers
+
+Recent assemblers no longer recognise the names TEECR32_EL1 and
+TEEHBR32_EL1. Use their architectural encodings in both the context
+switch code and the trapped register handlers. The instructions are
+unchanged.
+
+Upstream: https://github.com/xvisor/xvisor/pull/226
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ arch/arm/cpu/arm64/cpu_vcpu_switch.S  | 8 ++++----
+ arch/arm/cpu/arm64/cpu_vcpu_sysregs.c | 8 ++++----
+ 2 files changed, 8 insertions(+), 8 deletions(-)
+
+diff --git a/arch/arm/cpu/arm64/cpu_vcpu_switch.S b/arch/arm/cpu/arm64/cpu_vcpu_switch.S
+index e4b9c8b..fb47a6d 100644
+--- a/arch/arm/cpu/arm64/cpu_vcpu_switch.S
++++ b/arch/arm/cpu/arm64/cpu_vcpu_switch.S
+@@ -82,9 +82,9 @@ cpu_vcpu_sysregs_regs_save:
+ 	and	x1, x1, #ID_PFR0_THUMBEE_MASK
+ 	cmp	x1, #0
+ 	beq	save_skip_thumbee
+-	mrs	x1, teecr32_el1		/* teecr32_el1 */
++	mrs	x1, S2_2_C0_C0_0		/* teecr32_el1 */
+ 	str	w1, [x0, #ARM_PRIV_SYSREGS_teecr32_el1]
+-	mrs	x1, teehbr32_el1	/* teehbr32_el1 */
++	mrs	x1, S2_2_C1_C0_0	/* teehbr32_el1 */
+ 	str	w1, [x0, #ARM_PRIV_SYSREGS_teehbr32_el1]
+ save_skip_thumbee:
+ 	ldr	x1, [sp], #8
+@@ -154,9 +154,9 @@ cpu_vcpu_sysregs_regs_restore:
+ 	cmp	x1, #0
+ 	beq	restore_skip_thumbee
+ 	ldr	w1, [x0, #ARM_PRIV_SYSREGS_teecr32_el1]
+-	msr	teecr32_el1, x1		/* teecr32_el1 */
++	msr	S2_2_C0_C0_0, x1		/* teecr32_el1 */
+ 	ldr	w1, [x0, #ARM_PRIV_SYSREGS_teehbr32_el1]
+-	msr	teehbr32_el1, x1	/* teehbr32_el1 */
++	msr	S2_2_C1_C0_0, x1	/* teehbr32_el1 */
+ restore_skip_thumbee:
+ 	ldr	x1, [sp], #8
+ 	ret
+diff --git a/arch/arm/cpu/arm64/cpu_vcpu_sysregs.c b/arch/arm/cpu/arm64/cpu_vcpu_sysregs.c
+index 3e15cb3..1bec090 100644
+--- a/arch/arm/cpu/arm64/cpu_vcpu_sysregs.c
++++ b/arch/arm/cpu/arm64/cpu_vcpu_sysregs.c
+@@ -180,11 +180,11 @@ bool cpu_vcpu_cp14_read(struct vmm_vcpu *vcpu,
+ 			goto bad_reg;
+ 		switch (CRn) {
+ 		case 0:	/* TEECR */
+-			s->teecr32_el1 = mrs(teecr32_el1);
++			s->teecr32_el1 = mrs(S2_2_C0_C0_0);
+ 			*data = s->teecr32_el1;
+ 			break;
+ 		case 1:	/* TEEHBR */
+-			s->teehbr32_el1 = mrs(teehbr32_el1);
++			s->teehbr32_el1 = mrs(S2_2_C1_C0_0);
+ 			*data = s->teehbr32_el1;
+ 			break;
+ 		default:
+@@ -219,11 +219,11 @@ bool cpu_vcpu_cp14_write(struct vmm_vcpu *vcpu,
+ 			goto bad_reg;
+ 		switch (CRn) {
+ 		case 0:	/* TEECR */
+-			msr(teecr32_el1, data);
++			msr(S2_2_C0_C0_0, data);
+ 			s->teecr32_el1 = data;
+ 			break;
+ 		case 1:	/* TEEHBR */
+-			msr(teehbr32_el1, data);
++			msr(S2_2_C1_C0_0, data);
+ 			s->teehbr32_el1 = data;
+ 			break;
+ 		default:
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
