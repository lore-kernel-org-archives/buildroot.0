Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176DF606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 02:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UJphRsGA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlfkpMuP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8708740612;
	Thu, 31 Dec 2026 02:56:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1hdJ798C62zm; Thu, 31 Dec 2026 02:56:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 60AE1405FB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798685780;
	b=O9XfHnBjPMlsh9iEyxVeuvEzm2kAPenTAooZ+gztVfjjTyRMsrRnsRx+nHR2VhHwgt8z
	 y3eYRqJyjEke30GDpsU3IKbT4lH7fM9Ju+MTfyhDROekjrn2yORd+MLlE2+gwnM9IbwLO
	 wO1iS7OCQECU9JSCp13/yGDrQ/IkGheFcYapo2rNlKR6fxhdOewAXEcrNg/eP6jQo4v8O
	 1ke9NNtgrDj40A26CSolxSPaz6bpByNJltOARTnd33ZeK4ps+sOH3qi8+JPMteLUoHO1j
	 9KiXTdGA1jwYCn12Jz2rI20QC750TrTFvsnzyIBZ8zXZbUFLrBYGalXQb3MrIME9RWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798685780;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=c4YfkGNepBrQHb4e1MKzvB3+XuE+LIlFSg6A+pOzKqw=;
	b=dxGzrxG/HywivcNoHtWWti+Ir/HyX13WtsuFBK8tGE8+SxxrH1H7/bGXItQSjOZVFGyo
	 PL45Neshn9LygmtEvlXpGuAFSJYRc4AhECJmewDcsnSiMmLdcGGG9Zk5zPuJMZYdTCXom
	 pnrHAMrd1fxDzPWyv9Cq26DsVbawK3FPTECzyzrTGkS5AhLo6ggiPJXIs3Lchr+AEGEh/
	 ibYapt8z4ONiiDcJ/fox9RkSvv0qcYOTFqM2mBBrOcoht/AgRA4+WMX7Bs0oCgJzFW5MQ
	 CZZHNnwMzXcEZQSJkXsvu8PxjLrxOsqlggJM9MpNsNXBTsSAUSsQ7IDdoRv353OdMKg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798685780;
	bh=c4YfkGNepBrQHb4e1MKzvB3+XuE+LIlFSg6A+pOzKqw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=UJphRsGA2SyYFcWUgAryqAgWLH4JHIg7OL+vEvroKt4smzsUI04aRMnCQ8QvpniCK
	 DNgYKhnmzdH2fuqrNZVKZWMtXiXoWgVjd5yT86OsGqgBaonvZbqRDsRJMUYiTghkNX
	 OBp9MkhiUaD5ORsz2CtW+da063ffONeVqoSj/4AtnPXE+MGWKQqKat3dBFoF0DCGzP
	 E62GJhshb6feM7zP9UxwpcxkDUqjTRrYF+aynL4zT/US/HH4PCyhekPjk61vgNMCSV
	 ZukgayDE9nxj3iJVrpGOEX1njYOYEM7atJSNmK4mszflvxUSohyqJbY+KPH7t/2Ttj
	 GRmLkYq5QxeAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 60AE1405FB;
	Thu, 31 Dec 2026 02:56:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DB255E2E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 02:56:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D79DF40149
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 02:56:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qdT7Y6G264IB for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 02:56:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1A7474007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::435; helo=mail-pf1-x435.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=YlfkpMuP
Received: from mail-pf1-x435.google.com (mail-pf1-x435.google.com
 [IPv6:2607:f8b0:4864:20::435])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1A7474007C
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 02:56:17 +0000 (UTC)
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8f2f4266d5dso334106b3a.2
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 18:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798685777; x=1799290577; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=893D6LtvDN1O54H5Xe3dTKFxa0gsB5Wjt3oKO7u4o/A=;
 b=YlfkpMuPkdte0tpROLR7r73H1I43bKZrCJUQD6EErTicmRMye2Qhd05zLw8FsvoRvi
 uJv5wkpK6Piep6SXtYxS2wo9PnWE+7buVx2AWvMwZuIWmToxub+cyUYuvErrTDM4oF6a
 OShEKMFwno6uRRIvfeyFfzfNMKP+X8pEGtlkmPnz9qfwwEhEz7btmz6ZNDXKDWyHFppq
 bM2t95PBob9eLD6Qg3TzaPBnBZLWWRanX478rRUnBlAY9HMWDGFLIBdnSj7I4Ek6m4mP
 eEUevAAd//TYrn/BRX77RguKrGY+MsuPY1O9uFqb3FUMrSfE7uX9sBbSqjs1Ac7LLVhJ
 sTCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798685777; x=1799290577;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=893D6LtvDN1O54H5Xe3dTKFxa0gsB5Wjt3oKO7u4o/A=;
 b=xQhgCb5tdvYCA3IDefWYw1FrLPACj9FXKXZL7r616Qbp2v6AtB8PEbYKyxVl1O5YQM
 vBojbXVhGz/K5ehGqNsv1ta7wTqKxknZcL439ZaBLSQUTFTCEdDd28uGQVvyYbtONCBC
 GTXDHONIomyvpEDF6yvVk7i3cKH7S4TedWO0VFOfrfCbD1iZ1Iq4lSNYTrAShZe3hGnm
 keUqKOIMchl25VVAB87/csnjLREew/Y+0rOXTIotC+Q5aj8odDmXUqWYYmVz39031udg
 QoNO3R4DCTLQzlA1yEpXTo0S8BrJgZ7Y/I6WgMrVadPqlT2A0ngVdQ6tv84oh7Rv8aqt
 TZ9g==
X-Gm-Message-State: AB4q+uH8sw67Avdmr03zDl3Vwf8Rad1d2ovOL6J4AdXS0Vxrfekwif+F
 44yCtePI0dgkdhidTot/S5yNa8/WnXkiF5AkA2DKSqnznRn6jBGpT1zl1zfkNZonejqCqA==
X-Gm-Gg: AZFdTZev/t6WloZdLFJs/R37iNi5+bE3LnsAwkJ7eXjb5itoesF1ObhjOtmbGCSCPGY
 3KrtcSdzQNr8T7N3w0RPq/dThVUktr2DjkRydtSh5wJhe0j0kQ30HESzngvfKqz62TLhVis/8ZV
 Ret5XWmqw62yrDZmZEndjApWuJUHwiB6Vex95VVLeVW+PH9mAYmmyMVCxNtAsPDpbzMauoMj0uW
 5kXXMEFji9gw6C7zzPrMBZzqvVHU5RmhRTKOg6yn0dxgMo0NCCB7AKZ8VYk8d73/0Ku7CfcPxx6
 zTVACW/TywqZvT44lzYTRGwSGcp71dZi7CGYnTnhcOEjqWRO0xMbc1RuRMiEaovzPNDBGecqGiN
 M42amO0HDBgZibvjvo5GnjRp2ZOggkgUeJhgvp3ohWv+A3JajWR3du/wn8IN4W+PFAgtAyE/0+u
 m1cChoDqFB23vGYEnYbIZB1hd3GPoBcp+a9pesIbRMIuyQFfcUnBS2B0dJQAffQn7boiDpS1XeG
 xs4QPQM/kWRjFBjJSDrdDX9k2H3AaiQAYZS9OQdaLDhhaETbnBgklreBUhFmShpd2Qi+L5nxwJ9
 pk8O59X74KGXMojdpF4u1IQi8GWKNIKUEEAUM7x2Hn9Vrg3kDBBWdhScUz++IQaewVbaKsUNWFC
 29RR7oNOVhnLHWh1xzzwc8iTM5YTQhrzlD6D/qDsxqNE5Y/U/05KhEFQ77libsbCTi88SRtKLWb
 6hAnQ=
X-Received: by 2002:a17:90b:1a82:b0:3ab:36c4:b4ff with SMTP id
 98e67ed59e1d1-3bbbb4c6810mr22245764a91.24.1798685776897; 
 Wed, 30 Dec 2026 18:56:16 -0800 (PST)
Received: from arch.localdomain
 (ec2-32-184-225-181.us-west-2.compute.amazonaws.com. [32.184.225.181])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm57786582a91.8.2026.12.30.18.56.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 18:56:16 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: buildroot@buildroot.org
Cc: Jun Yan <jerrysteve1101@gmail.com>
Date: Thu, 31 Dec 2026 10:56:02 +0800
Message-ID: <20261231025610.35550-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/fastfetch: update the kernel headers
 patch Upstream tag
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The patch was merged into fastfetch, so point to the commit instead of
the pull request.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 ...inux-fixes-building-with-kernel-headers-older-than-6.3.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/fastfetch/0002-GPU-Linux-fixes-building-with-kernel-headers-older-than-6.3.patch b/package/fastfetch/0002-GPU-Linux-fixes-building-with-kernel-headers-older-than-6.3.patch
index a603ae8a0c..f45fcb8277 100644
--- a/package/fastfetch/0002-GPU-Linux-fixes-building-with-kernel-headers-older-than-6.3.patch
+++ b/package/fastfetch/0002-GPU-Linux-fixes-building-with-kernel-headers-older-than-6.3.patch
@@ -20,7 +20,7 @@ Detect the pcie_gen member at configure time with
 CHECK_STRUCT_HAS_MEMBER() and use FF_HAVE_DRM_AMDGPU_PCIE_GEN to select
 the right fields.
 
-Upstream: https://github.com/fastfetch-cli/fastfetch/pull/2938
+Upstream: https://github.com/fastfetch-cli/fastfetch/commit/00510185cd7e938b38bf6a0bbf4337fbfe7ec0c5
 Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
 ---
  CMakeLists.txt              | 13 +++++++++++++
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
