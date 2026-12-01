Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43704606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=L2gGGfmH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HP0jMaWb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 771E38105B;
	Tue,  1 Dec 2026 02:42:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OEPzWncMG-gM; Tue,  1 Dec 2026 02:42:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4E9868107C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092954;
	b=ZQDvg3aT4h29VcQIvc/tXGF3vdFKEMpg27CV/WB5oWxyMmVxPFtLb/y3CS3BjtWtY8s8
	 hOB0mdmfy9Kag4Yzo1l1fBjgmcpLLt7PesdSdUHoZa4KZzvmnuawM3FLoTtq4SbQQzZrM
	 A5TNkJYeGLAoA4ZXmqwpUYLx+f5Fsw++rQLtHHRznGcxQL9pl5tfOgKtEOoqsw3ie61VY
	 OpXCzmAxkUKZzHUECG2UwS4xKFMlNmJehYyGbj6ln37uQ1CBu5p4gtk+7a2FlOj2gpOL9
	 cXDOp9EdlkjczEQj32hF88/qoFmt+FSGM7jv7SV4o1o7ZWzP3pj6QnhrwPdaRA52Vew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092954;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=xVts8FZfAPq3XAJppVq9K+agphb7Pc145oSWPW0f2hY=;
	b=rClcm3+2V52O+QBYshnE0a+ncTRaO3yW0nMxiuMjX84ZSdTbxbX9FxNoXU5s8TNNFVMW
	 8A8I4u9CL0vK1kfqoSk1+dPR/EaRCFw27BiWVy+NeHr2U6y96SIKqmizUWZrVboxb3YFd
	 hv1nPQaggHT8ZJQZuuMaKJjWGAe7BmsUHTCur4Yf+C8bNDshKg9MZnfNVPHCgVruCHAgp
	 n29WoDeFFTwZuqxMEheneCpn57LogmvX3WY97bAyfvOhTZ6daNplF+rvPvRFX6Yf5gB0+
	 D8E1/30hriyj8OmbvhY2XrvJ5jLsjLWQhmM2CFdHmPzvbv6bJ7QIPxX+dASAB6Z9gxA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796092954;
	bh=xVts8FZfAPq3XAJppVq9K+agphb7Pc145oSWPW0f2hY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=L2gGGfmHcWZ1XHUYyknAoIG6AGnnPnJCNF/G6WpGzMp4P11gS1/mgI7kkX6/aX09d
	 7rD0Hl7PiSCfDcZNhLRtikImxsxlY8zIN+GpvM1tMKjJFX4515Ml86rAULPS3rGuUq
	 HH2uvxnGOYgzc+kvrts6AGa0+yiHtQL5gY8XazfMblzYUYJKtFbcyXi2A1AogfuvQY
	 I7lLi1Q5whkse/9XIhVNapM2978PtrIUmmax/+fOUemwS15QSTPbvddy2KjbNwJLnY
	 M4rtYIsa7NBt/ldUlU+EL318Mwb/jhGTwZfBTgJF0AqgytCYdJMrND+RxEgKUNQHO4
	 YENpGArUuT7Nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E9868107C;
	Tue,  1 Dec 2026 02:42:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9AEF8373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:42:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 803334071D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:42:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fo-0nEDfoeWy for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:42:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 60C9140722
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=HP0jMaWb
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 60C9140722
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:42:30 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-702fd86d674so7359654eaf.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796092949; x=1796697749; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k7vUg/MJ4+v8/1nXkLxvJmURfxgvZAY8iUznRfndB+o=;
 b=HP0jMaWbx6bAESlcBSciMUF3hXG9NzlqeNIPzIkfMYycxAAMGsFkXLJZNzqZVUJde6
 vjZJNmNC989dPWTr989w8bKZxVLi+DH7zBWKH/FC/lAVVg8caIjb+4UoTdH0FWC8pqmi
 VMcUacZ5NXyQmgAtH0PCY2dyGs4HeBZbNRt/U1WFa4/w91CeU1jOGRDRXMof5M+Bl531
 GWnW1nl1RCGWs9hoT78AhpOkbClBMkWoyLOBhUDeApMjEfH0R2P7G0FhruPa21wQLFOh
 Y4jG/CADf86sQ6CXWuz7bSXxjI6YvlyscUZuv9bcUA4M8B/yUgQVs1d4dhh9vWUSoYkO
 +1og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092949; x=1796697749;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=k7vUg/MJ4+v8/1nXkLxvJmURfxgvZAY8iUznRfndB+o=;
 b=fBmGVI/xn5GF2K3XtOlRg/c2GHinSCFxB2x7HBrcqMnzYx+iqFw0a9pJDDeU8Xb/md
 aCl29xj/1UijVgcSpXX6QkqYPE3QnkVJA7y+UMXBEF9QEEeWPFzbiPim1+Kvt8jjs+HZ
 RNMqaj55BP3dXqRwhPgTzYq1T8nFz2Ot4ZitQImD+FjjXW8xuMeujNo/BNffw5yWLUsA
 3AVo5mO85rJ4WMr5Hg1cQdqzf1V72BPJ4E/XzBSCSWJjQI4C1yLspce7iVumHXkqEZ3q
 UdOFNe32kjW1D1zcO73jLRI8a5XiJgZnKfwv3ME4WeRqvkYHfNW9zwGA2eZ43wLfGGFm
 3Pzg==
X-Gm-Message-State: APuU4Z+4qeMwZ6N+RxFcw0Qpla0EHS+cYeX2q6MINZ7b3bCbFvdzPjH8
 5cwTekwunGUbXIWNNQb77N4SdS7hKnZydTtWRT24rMcXgBDzIVlbsct+iRHlcDuFir8=
X-Gm-Gg: AZFdTZe/MCWfB/Z00kfphICVqmXcWOTbI7MfaZ/j0H4xoyXfkuXOeB8dV6/ht+0cS4X
 FDPwEnT8j4MsRbp4xrdrccGggIzxiOSWfZ4qpDWXIhk1EQp6ylFIv30BZK9MErrZ7IoeisVyKRF
 4tCmH/CaYNprDUNssC7K1rIjNe1CcFAziAhgp0SQG0D4gquRM9lNIE/9gBk9peg6rjwFLNbxaBb
 t5eMhTAAuggv+OsUTcXizKVSlp32uIWA5Aos7j/eyhv4ZMVzU3Ugg4mhFLZ4+rkI84vZWQMIZvV
 HNITi//ePyd2Tc1y7RPd10CWjcO2BuozeBwn75Kf19ZrYe/em0A+9x65wQW/lItKEXFZZknJTVC
 31YmxhG4a8Qwu/30f3lMC4jtZxzcJVIMHIyyY7X/GszZkzwsGOQzZvuTG8h3u1vJebW9oF0/Z14
 3FMcN3cEzDPg+xKs/vvifjvMzx92wffwNDXMRLzc1Has24koD0yjnGkGl8U2YzkAKfQ8TIAryqU
 EZws713k7cGAYBNzc6w+5BV2l0ZyL5pcqj6GInWwYgIVCJmxn/5RfIQuOc9sbOCC+Wsbo98phFN
 l+eBnUWmxR/F4ATRDTBTDrcahfxaTXzsgIlDFajOWEyWMouEofTZmDGr0iFaokvrsi6XuxtAhUs
 KbyL02oEIKuxVGxm6+A22BwJ3Mdc26T/z80FvxBIapgsyfOYNjg4kFFPQKRMQlLZai/vW+gtxz5
 U0jUYvc2fb/PKrljie9ryhA2bu9FEJEDlqCSGfZtmDfbo0TWJAJIPNScCs0JlJo8Q0wR974CvhB
 7a3Idd3FLzDb4+ilhcK8lLl
X-Received: by 2002:a05:6820:709a:20b0:71b:82fc:ad8d with SMTP id
 006d021491bc7-71b82fcb4b9mr11260161eaf.65.1796092949221; 
 Mon, 30 Nov 2026 18:42:29 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b37ea818bsm24914023eaf.1.2026.11.30.18.42.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:42:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:42:20 -0700
Message-ID: <20261201024222.1876061-3-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201024222.1876061-1-james.hilliard1@gmail.com>
References: <20261201024222.1876061-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 3/5] package/python-sbom: new host package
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
 Fiona Klute <fiona.klute@gmx.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Provides the Hatch build hook used by filelock and platformdirs to
embed an SBOM in their wheels.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-sbom/python-sbom.hash |  6 ++++++
 package/python-sbom/python-sbom.mk   | 20 ++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 package/python-sbom/python-sbom.hash
 create mode 100644 package/python-sbom/python-sbom.mk

diff --git a/package/python-sbom/python-sbom.hash b/package/python-sbom/python-sbom.hash
new file mode 100644
index 0000000000..1d5db1ac7b
--- /dev/null
+++ b/package/python-sbom/python-sbom.hash
@@ -0,0 +1,6 @@
+# md5, sha256 from https://pypi.org/pypi/python-sbom/json
+md5  557efc01d78b9e99c2ec3ec1086bf2df  python_sbom-0.5.0.tar.gz
+sha256  fc7b2c46fa40f52e587ac59cada775e83dcac231fafa90b7a71c3554527ddfb6  python_sbom-0.5.0.tar.gz
+# Locally computed sha256 checksums
+sha256  90e25e1faf2a4aaea8d95ee8e7f5738b052a1acc0c9c58068101f931a86bd588  LICENSE
+sha256  6c29f22a4a7385285c6f579ec9f33c5e989f00739d6b257243a0b082ec9447ae  src/python_sbom/_validate/schemas/LICENSE
diff --git a/package/python-sbom/python-sbom.mk b/package/python-sbom/python-sbom.mk
new file mode 100644
index 0000000000..f814c724c7
--- /dev/null
+++ b/package/python-sbom/python-sbom.mk
@@ -0,0 +1,20 @@
+################################################################################
+#
+# python-sbom
+#
+################################################################################
+
+PYTHON_SBOM_VERSION = 0.5.0
+PYTHON_SBOM_SOURCE = python_sbom-$(PYTHON_SBOM_VERSION).tar.gz
+PYTHON_SBOM_SITE = https://files.pythonhosted.org/packages/eb/2a/c65b33d002f4cb910afbe3a9cae6fb12cdf348fe62fe48c2b746401b079f
+PYTHON_SBOM_SETUP_TYPE = hatch
+PYTHON_SBOM_LICENSE = MIT, Apache-2.0 (schemas)
+PYTHON_SBOM_LICENSE_FILES = LICENSE src/python_sbom/_validate/schemas/LICENSE
+HOST_PYTHON_SBOM_DEPENDENCIES = \
+	host-python-hatch-fancy-pypi-readme \
+	host-python-hatch-vcs \
+	host-python-packageurl-python \
+	host-python-packaging \
+	host-python-zipremove
+
+$(eval $(host-python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
