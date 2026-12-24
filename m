Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12011606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aeaUvsKz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eObptS73
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E503360B8A;
	Thu, 24 Dec 2026 08:55:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2i2y3nTH9qdy; Thu, 24 Dec 2026 08:55:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 04BFE60B59
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798102503;
	b=Hnq4J7qe8Ua4WmiHdYwSujFQnrWtxy1G3jfeKinLlXmb2t5pAEdwaI1uE/kVysyW8XoI
	 DLarVWSwZiG0tU6KvyKCqiJRFzwTMtbklpUqUQzP0ONIRmHpYM0xGrZZz9CEMz4l6B536
	 DlY3ps9t3+zgUypxELTt0OoGPpMp2Ac+9HEABlaBYIjQLdOPf+u2CrmQszqx28VcaSBy6
	 ZGtAlSQHZxhlH3PBuKd6ElQPskko2dkT075a2yv5cFEKVbNjHJSuU8vJtp3ST7Ql7Oj3y
	 Q7t62aVt6iCjVmscHEp1gAvlSJClofjVbO80Cot2I7A2WMiiL31WtXUVkjPyVP+nqRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102503;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=MIn7tdUyxO24qiMnr4SFgIpfmS8QET+XM+cK26iH8FY=;
	b=HtmVN0STE6nB+JAxFry1/NGfjs8NvzIH5G0kcKXKKIrfKtwrFsjre3WYieFe1Royu2NO
	 cns+6sNHGb/Fc5H3mX0KRFyTq8r2s6L0zI+5xxtumkk51fq73x/S8k1wVVs60Q9+mjWJH
	 Ma1N+GwzcYqxCUV5ScBAbh44N/6yj3zYqepG2yXtXTYadHjV5Ls5A75+h5x5UN5LUh7Q6
	 c5HrWa+9u6Jr2tBb+2Ap6/6V9o7j+0zO0wLOPi62WAUxA/+RC2irVeMyK90/PMEoKIxdd
	 IAWWzxLOVds6Tz3cxwsed/CAxK8W1CNbJTZIRliruJ0RHoJ8cVc/9vSR6ViN2GMGSjA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798102503;
	bh=MIn7tdUyxO24qiMnr4SFgIpfmS8QET+XM+cK26iH8FY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aeaUvsKzbKT99RQBn5pPU0hFesZ2DuqDXjmNatfi8R/YTx05hPS7T6v2N3WxBVF01
	 cdwLay63Hj0yQWI9ICivw/vOk7jZSABBkHSJy3DpIe7loqf9JuQwk0is1SC2uyarnl
	 3fhNt0T2tKldzzVFLEc14UfmMWz3Al6wCrTTLiT3RiYTbVmeQXmtxJ8bYHmo84mxmM
	 qBiwo8u0VwkcQPbx4Dj+CJpkx5L0iKLmls1iwCxUL3k/UxV+faTnjC/ApeIVk+ykYr
	 41dpg3AtTjhSQItvIxKti3KxZ7jROzTSpa8LtpgkMVfE0sC5/vusvXnVlZW1p0OEVV
	 VUXRSz50E5pVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 04BFE60B59;
	Thu, 24 Dec 2026 08:55:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 68E442F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:55:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 66561810AA
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:55:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z06BNvX7H9sB for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:55:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1D549810A3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=eObptS73
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1D549810A3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:59 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gebBxFvaz6VShgebBxmkAE; Thu, 24 Dec 2026 09:54:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798102497; bh=iL0Ksf0vCnofXXB0Qj5SQC7sbapz2sTH/0F7XT/EYrc=;
 h=From:To:Subject:Date:MIME-Version;
 b=eObptS73hN8EK6Jga+EbfBfFP2Bj25B7Chux2u8s4nFjn3u0LVgoAjwAdg488UxCe
 1TXED2gOXDkwnZOZ6CVCPYIqE662hROw9Xa73A1kDT3gyc10nUw90DvWfIPhaWmUOB
 1V8h4h+nW1oPmTM8beJAECRqiaYOXMxX+RRMjNCGj6EJ0m8sYHZgjWvLFaw2LJnq/I
 hyRoc+FKZlIZ4YKObtYdp34qD6jWNSi5fAvdnhxaiWtnKOPCLMftvUpJEWV3dJz2L2
 rToLU0XXXh07i9+bQE70zbaStav4EjDGs5NHGd/1Zzk7bj/ya1fog2vMECpWZml2mG
 vW4ekoulOz2BQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Vincent Jardin <vjardin@free.fr>
Date: Thu, 24 Dec 2026 09:54:50 +0100
Message-ID: <aa73cedef2076780e8a53415db78e87fedd7134a.1798102464.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOTb03BtGrr3kyXTxhWfSxl09gUlHwpB7SQUtHhgA4gij9ANzS9p2AfmBXwi/5gbZyDpscvkzVOiLQAyR6D9adMKX+PNG2aCLscZRdWtXR49pez5rZmo
 dhk/1UpSiB2Vz7u4/1vg7uoRT5RxzNlT9LG4zCDshNRtn7h4LKZvR237e7FoU/B/vni7eQviJuddfPoby6LpKVzOH8j774ZbR4ndWVCCMw0Dt/Xk2O+ACsob
 L2sr1sbmBZiNAMQ3prO2/A==
Subject: [Buildroot] [PATCH 06/10] package/sysrepo-cpp: do not treat
 warnings as errors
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With BR2_ENABLE_RUNTIME_DEBUG enabled, sysrepo-cpp adds -Werror to the
debug flags. On i686 the narrowing warnings when converting chrono
counts to 32-bit timespec fields in toTimespec() then break the build.

Remove -Werror from the debug flags while keeping the warnings visible.

Fixes:
https://autobuild.buildroot.org/results/6b10b2a329b7ac22465d0219af3fe744c38285d6

Fixes: adc2d87190e2 ("package/sysrepo-cpp: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/sysrepo-cpp/sysrepo-cpp.mk | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/package/sysrepo-cpp/sysrepo-cpp.mk b/package/sysrepo-cpp/sysrepo-cpp.mk
index f211357abd..b1e533600a 100644
--- a/package/sysrepo-cpp/sysrepo-cpp.mk
+++ b/package/sysrepo-cpp/sysrepo-cpp.mk
@@ -12,6 +12,13 @@ SYSREPO_CPP_INSTALL_STAGING = YES
 SYSREPO_CPP_SUPPORTS_IN_SOURCE_BUILD = NO
 SYSREPO_CPP_DEPENDENCIES = sysrepo libyang-cpp
 
+# Debug builds enable -Werror, which makes the conversion from chrono
+# counts to 32-bit timespec fields fatal.
+define SYSREPO_CPP_DISABLE_WERROR
+	$(SED) 's/-Werror //' $(@D)/CMakeLists.txt
+endef
+SYSREPO_CPP_POST_PATCH_HOOKS += SYSREPO_CPP_DISABLE_WERROR
+
 SYSREPO_CPP_CONF_OPTS += \
 	-DWITH_DOCS=OFF \
 	-DWITH_EXAMPLES=OFF
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
