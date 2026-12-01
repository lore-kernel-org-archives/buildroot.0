Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6AB606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U9/c/In4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DeW/5Jxx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 20AB9608A0;
	Tue,  1 Dec 2026 02:02:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TE9Pxg0TK4oc; Tue,  1 Dec 2026 02:02:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8645460893
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090525;
	b=pAHM/8qWM0m/Elhm0R4GIcmPQBiFOLHR4Uxv3hV3+a3x4AE5ee5YKO3eDxA/uinVSNj+
	 NLjSThG8btBeqy9UxY3Dqpxf7HZvw+SPEaAx+O1QelVN/xiUK+DBHkNawnx9+pY+ql9V0
	 LukT0S8kZdV+oVfAvGVVIQjKUFlRhNC9RZr4jz3Mg+vX+C3xKB+TyBtj/4hR3S+f6FPtV
	 6bl4LV8lIH5h1QLXE6Y7pxRoWHk3xWl/g1hNGnConIsAIfBW0EtLJ2jqpgrJAkYRSeSrj
	 9m2aIPSfCYS4W9kLWiht+TOgcTf+nNjzFn1F3rjQV3IwrUjrcrGyDlz0GgkNflJShDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090525;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3les3J5RMatHo9QWgabIF33yNwokOvCJCnl7FlTQ4Zw=;
	b=hDwzFtEd3Cf5cR3MYvVzgoQdrFe7c3qCodgls4lvqaCP/Nqf7XglMe9vQIbmQo4rHnvO
	 p8APKjuGkeYsjp9c2DbeTjfFle1RoKjel6UFmHCcedUjlAhOOBgSanFU8Kn9m83R5PxPF
	 i++YnuZqPL9Jng1SRzXPso+BaawwXr5O7KjCsS/ypJbN6qaGIZNxVpukKSq0skDaM+t5K
	 jhtgEHqQT6xOOufa4O7JgDRDMAPwdUWrnOY99oPMOTJSfLOTm8/UuwPOdhNvViwcfT0kM
	 NFhjMPYO5UXuRcFMCLC8al1o33UrOnDVnVkS9A+axyKii0L7TQHgrqd8HK0IJW3IXwQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090525;
	bh=3les3J5RMatHo9QWgabIF33yNwokOvCJCnl7FlTQ4Zw=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=U9/c/In4ncE1G9F1Wmwkka+9sHJJnRiNKgacMpxz64psaHifwg1pPhv20uOkihtC5
	 R53JbCygdclh3HSLoz1JMpmBf++lyDNLkXCMM2lxnrO0zm3HIA7Jz1WCbAW225wMDS
	 5yDmASucvpmi4kPtpzwFuUd80edcW6WNEYdEyOCqCGhRu/Enf6p2YH8GGZn8+4Ec2o
	 dcMBtZGsnzdN7C6Se9l6ESy3bTaSwYu0dOZN65X+eLRmT1rT+H6PwPvpstI370fAg/
	 0aSsQXBmf9AiJlfoITxYLMwDkXp1fcU2PJ2UVEGMv7LjrCJyDcLTE/7gkY999TM/K5
	 IsUb6FLq84zWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8645460893;
	Tue,  1 Dec 2026 02:02:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A2AD5325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9503D4074C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yumMs6G7HVpv for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9FEB94074F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DeW/5Jxx
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9FEB94074F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:59 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-71af0656bedso6879832eaf.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090518; x=1796695318; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RVrFJUAiVinUuXqu9efZdOR/Gnd75AtatGvrJhgFH44=;
 b=DeW/5JxxLzWFQXiaCcawmgQUr5bB1wuzeIH7L12iuoV/PMXUrVKHt2YPPSPCJ1Zc5G
 D3F8XftNBK5rOdYy8CrmgDHJ5sdZeHBMYujtl+W3UGgXRUq41PtBnKn7FZxi0b8W4ir0
 v+91AlV/0/HbVcqI1bsQpDSJNuC/7HELGkoHrCTUErxXaWOUjXOHNzBpCAWjZK09KhQ+
 WwoSoGC/xE3ouMzGrAF0Gm051ynfmJNBDYI9oVLrLRUkrDW6csrlgbCsou3uvUy5FzdC
 pD3GwvuhGR/nsw9hcy8d99zbIC+RnY9S87pd0eamv+w+tWpM1fVxZPWt78RjjA9wyVmy
 BQ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090518; x=1796695318;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RVrFJUAiVinUuXqu9efZdOR/Gnd75AtatGvrJhgFH44=;
 b=Y+GW0tglZmGTwvi4uK3l5Tm1wHPaMFW+41UrDlxx/Gyl8Vs23jvBBoTEE/pyBIWOR2
 ehxdS0e2RYtELa0QAhAQ+DvEvoyUVRXKVdNuF/jJBdS1ILaAowJW+8zRR63Cddv7VGaI
 v74B6mwkL2BzBZtZrorZlTwwJ9u8eV5z++m8hFs4ccMT9WejTu3mhDphTLXAOZtrtn1T
 PS3cGjoH5om/5wze/P4Mw38tH03Q8Zj+FwLB20RSamavo95P0YVuHMim4E8iy216xy76
 PsgzZWe6+StIMdFN1d2I4w5LZ6Z+Il7caDTkyhaAhWAVFCuSQg402XVWJpeOkPx7j5R4
 hWdA==
X-Gm-Message-State: APuU4Z/V/I/fP+fs7j+eHKJqCPDANrZKjyW2WwJ3Ntcr1dvRAR0VFQ6O
 m5ayb6Pwsk4GIlmCJhs8R0Vru15SJ7Zdo1mKYBSe01UzsMEcjkTVYI+AOqdlN/CbtdU=
X-Gm-Gg: AZFdTZduQonL0yhRGBokERxMuiv2eyyqmHfZzeHYBr8Xokh1Z9UgWPpaUgFoJBvuPAQ
 6bJTwnSoT644qtkCnh9kLww7uAYYGPQaF3BHEXsgHjIuJyonaDPGEfW4p+sIpAsyesAZhu8UxP1
 tLBSes/eLRG38DgCo64hHbSgYchIRCXHE4A8eP9HveFYkHWU8EDAzJ8X9DcgH5MxMK4noEdqdeR
 Kl3Mi1RFVmTbdBv/lMHv3ublZMA/mAOgQvsIKBYcCd1tDfmO2jioXV64hcwS9f3RZ0ELbTs2a0T
 zfiJH1owdkMGESov6f1zO4Se/kxf4rT2p14WDucjFVPBot1OtVOq1ftNJR2o5j+s2v+AGoIuDIR
 9PJqwESA5cvhuUZUEw4z4RY5UybRNIr6MZ27R9HW+M+zqDiQ2kl1xbJS3XtAIl32QcOTiLhgq3W
 ZRb3I/q76CuoMQrI4j5UAHNQRmAtCvvn3Aiss97GImz0qyUauEcx+5Tkj4S8iZ4gYPD7YONfeCv
 R4hzKRPq37oIjgMNnDtyGYj/e+S9s0ao40hhQURiuvLrXBU6vc5aH/oEMjMMSgP23ZKSWuj1K53
 ZlchLozHHYcowEYvtE1d8LN+E6ySdF5DprBxTKXdGH7jx8hbLj+Yq18pM6dU+CQRsZOEVmgp7RZ
 fpEFbTVfhVWmrI5298L1IgQWmFyZibLfPGXKiCkS3wvKGOcsDI2DeQjty3kWjtuc488zNVJut3d
 3gDF22DUmUbpD0iKWKAPdyN/SZ2s3kGxufhMnjfixoXb/M34ktnJwwBgmusDhhfukZ8h3YERGim
 Yk/
X-Received: by 2002:a05:6820:1501:b0:716:bfdc:a07f with SMTP id
 006d021491bc7-71b39401a71mr29789506eaf.15.1796090518524; 
 Mon, 30 Nov 2026 18:01:58 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:50 -0700
Message-ID: <20261201020116.1873731-25-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-jc: bump to version 1.26.3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Manuel Diener <manuel.diener@oss.othermo.de>, Marcus Hoffmann <bubu@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,PDS_BTC_ID,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-jc/python-jc.hash | 4 ++--
 package/python-jc/python-jc.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-jc/python-jc.hash b/package/python-jc/python-jc.hash
index 230889053b..f5bd4d4250 100644
--- a/package/python-jc/python-jc.hash
+++ b/package/python-jc/python-jc.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/jc/json
-md5  1d3871c419721c433f871b2776de4d69  jc-1.26.2.tar.gz
-sha256  6e57c302ce55d5862c1f7be1c2ba2baa630bea1ba690f6bb82a8c7e734b70fc1  jc-1.26.2.tar.gz
+md5  cf0c7a430c5afb0c55241a4a9fd0cb7e  jc-1.26.3.tar.gz
+sha256  19fcfa9c3d7ad4261bf9dd4accb4a1038c82902efe2463723fd2a3f163ce1ae9  jc-1.26.3.tar.gz
 # Locally computed sha256 checksums
 sha256  6493f2db400f4166ca0956cf192a41aa092bd1396ff463e7fdaf51f257c10497  LICENSE.md
diff --git a/package/python-jc/python-jc.mk b/package/python-jc/python-jc.mk
index 6649750f21..7ba3e457eb 100644
--- a/package/python-jc/python-jc.mk
+++ b/package/python-jc/python-jc.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_JC_VERSION = 1.26.2
+PYTHON_JC_VERSION = 1.26.3
 PYTHON_JC_SOURCE = jc-$(PYTHON_JC_VERSION).tar.gz
-PYTHON_JC_SITE = https://files.pythonhosted.org/packages/d6/6b/001e082ba68c5ba0a604a6664afb66a1302539da0fdb7862f5d7a9ff0902
+PYTHON_JC_SITE = https://files.pythonhosted.org/packages/6a/df/91be8b7fd6b3aa4d178680b7863e6562d544f93c30395db4212901fd0472
 PYTHON_JC_SETUP_TYPE = setuptools
 PYTHON_JC_LICENSE = MIT, BSD-3-Clause (bundled pbPlist)
 PYTHON_JC_LICENSE_FILES = LICENSE.md
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
