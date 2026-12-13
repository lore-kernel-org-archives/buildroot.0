Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F155606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 14:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZpFC5ZcS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=i+YjjXH9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B34A6065D;
	Sun, 13 Dec 2026 14:10:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JHLScpORFv3E; Sun, 13 Dec 2026 14:10:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8B1136062C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797171054;
	b=KNZREEV5fsTSByPpOFwTEJ+KgjEby3y+kT5hgkt0hzNkhmEFEadDICn7Q51y+pwv5JEB
	 X7hRcJvtYVbc/8/1F8zikeDp7mDfr2yMYwC2t0BfcQFDOts1ws/VIVdpgGCu9AZtBzbcZ
	 1JmldvS9sIlOFjfFTyEZYcSbjdx3+ds6TCGw1xv2EtY6XUikHJ280x9NoDNoZ3+D293KR
	 33iX3TUyYp85WxA43UtvYjToAsx+pPKVqDcAUw6VLaLG9ZQpLUksZDTuTX9XQvBmSuS/K
	 zLT+odUQA4K3Hq1SgqWSw1EXFF1HXqmfxaGV+2QPSWClZDcl4qk7H5Zg81NlL7SKWlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797171054;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=CSzbrhx/0fVy0uG7F2WDrk7V1jcIaw9rym1Yl64I+Wc=;
	b=tN9+WvGx+OG4gq7RRd5B/PrH+qEN22/Xi65svMzL2vomtKw+c+ML2QMPqPPBB1LDXmoG
	 s3rQwQwgcBM3019FI3khIMOlQaIzhnPDY8b9w2VUCf2WGCOszJMcpCZoz70QAXnQLwHgj
	 EOk0Lj7Dh7Sd+g7WNf/DO1TcVVii1umYOKwi+s3ChJ1Vq5NwPruY+MjgQ3HBgkBhlptpx
	 C6b4auSDMI2NMgxzR1QbWCi6LzJ0kjg4mb5kNGvyJe93dRBrYUQ+Nav72LyJa/Ks4iRTL
	 ihjDKzPezv96EDVfT1sYbUFrdyqjhpLDl9WrzkIqCzEYVMrc2nuwznb97jZadE7y1XQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797171054;
	bh=CSzbrhx/0fVy0uG7F2WDrk7V1jcIaw9rym1Yl64I+Wc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZpFC5ZcS4jFvr6lCf/fN+yb/pZ5tdhQ11vCWFnjqD5JeYGeOOjAgxvXIZ+86YCDnU
	 PsQ+9WOAJ36q0q0ip1JevLam1h82Zo4N8HYotv5rnMR7h6TebXoKtI2kcQvJjKJVYI
	 Mm0qlfUecNHkN8ypdOYaednBtVuwbW8gIFCsjgojuIJT6GH1fLNCSz5iNe9i9FM9sk
	 FKRD8lg5BYdOwGfX5/Or6mawIE8HKyjd9ZjOc5TMse4/r9ymENp5QA4JLIzERiZ7C4
	 1WJl3TmCk28OfDZZsSqo535rO8uEaCjje/brAXSz541abbRGJX+e5bQd6YyvBhXp4D
	 jIxTNNZXhMGUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8B1136062C;
	Sun, 13 Dec 2026 14:10:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 61FE9111
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:10:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 53B3640621
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:10:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jyZvO07dVof6 for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 14:10:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D20C64062F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=i+YjjXH9
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D20C64062F
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:10:50 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id ckHnx7AbKtleFckHnxNIFd; Sun, 13 Dec 2026 15:10:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797171047; bh=BZmqJmfFTOk3Y/EYryE7lPp4W0VaOo8OxjeDBpqDPoo=;
 h=From:To:Subject:Date:MIME-Version;
 b=i+YjjXH9Yh8JAh5QtFRz0tjtWgbwh+KdUFc5W7hIjEvbV552YxP1P2SwLzEvamQb5
 i3HB4wWPlRZ4StcLoUAmq0RpVzP9cM7irGjqkf+Tr9yJG7U5Kka/BOiCKuiYGw6lBL
 B9vAQTSAP9YiGw18p0dXD8K4YvujdstBBkLatfnOrT6Jd4T+RuQYCTSxSQ5/sVFpky
 PJhkeDmEwgpGW1eHpjK5yIKr+IHNzqkUsV21X2FeWsfomoyglNiudYC4QFgJhlT7K1
 9+WUwcv8L4c5B2KdD3FLhV0XN1CDHqx+OF1W+7een5HxLTcRXhBUHCPqpRoZG8fU7m
 A97C8YY9ZmoWQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Christian Stewart <christian@aperture.us>
Date: Sun, 13 Dec 2026 15:10:44 +0100
Message-ID: <f99405048e2d4b985a64dd91ec02f4c8ad1b0331.1797161636.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
References: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAbCgInrNrAZXAaKmEV16+lp5Tw9JnLWPK6T4Fqfv+AOod/vZPL+fedmhIy8U9I/pmKEdA4U8edy94rJS83nV7pbrDMR8TJzRcVHdnAhLFUzYE5iAvu9
 H6Xbp93VgR4Wtu+5KKvsvBDxsG56zSARblVGW6IQIxesekBwWpWqSS7Xl99fah+LIVSH/BZ09fT2+HURNdlJe0ojr0a9sXawxoE5LvnNT+kG8ZI0+d9Lxwap
 /sRErEvz2/ioBbeHN83RJqRFGDuGmnWpfzAp2KjIhSs=
Subject: [Buildroot] [PATCH 1/4] package/rtl8821au: conflict with rtl8812au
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 19714b0842 (package/rtl8812au-aircrack-ng: rename to
rtl8812au and switch upstream), rtl8812au builds a module named
8812au, like rtl8821au. Both packages install it as
/lib/modules/<version>/updates/8812au.ko, so when both are enabled,
the last one installed silently overwrites the other one. Both
modules also support 27 of the same USB devices.

Make rtl8821au depend on rtl8812au not being enabled. rtl8812au is
selected by the legacy option of rtl8812au-aircrack-ng, so it can't
depend on rtl8821au not being enabled.

Fixes: 19714b0842 ("package/rtl8812au-aircrack-ng: rename to rtl8812au and switch upstream")
Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/rtl8821au/Config.in | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/package/rtl8821au/Config.in b/package/rtl8821au/Config.in
index 24ea9b8c7d..6496aea1d9 100644
--- a/package/rtl8821au/Config.in
+++ b/package/rtl8821au/Config.in
@@ -2,10 +2,16 @@ comment "rtl8821au needs a Linux kernel to be built"
 	depends on !BR2_s390x
 	depends on !BR2_LINUX_KERNEL
 
+comment "rtl8821au conflicts with rtl8812au"
+	depends on !BR2_s390x
+	depends on BR2_LINUX_KERNEL
+	depends on BR2_PACKAGE_RTL8812AU
+
 config BR2_PACKAGE_RTL8821AU
 	bool "rtl8821au"
 	depends on !BR2_s390x
 	depends on BR2_LINUX_KERNEL
+	depends on !BR2_PACKAGE_RTL8812AU # both provide 8812au.ko
 	help
 	  rtl8821au wifi driver
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
