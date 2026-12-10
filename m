Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2614D606A32E
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GEzP/8nw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ME/vSAsV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F25B040BF1;
	Thu, 10 Dec 2026 22:38:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pnuqCMZCKPdh; Thu, 10 Dec 2026 22:38:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 13C0640BD4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942329;
	b=bYfbKXtF2WNyoMZvAIljvsF4KFVHW7NNoeFfylI9J0Lm03Rf9auxOkJbPo3e9e3j0CCF
	 mv3DpyOQT4uZJlhYKFuM0qcVY4q2xCIPHmdyp3uOfodBiTfyvUaXWmhjsqYwK/5KAqHVs
	 yhKbHRx8nluOCyYE9BnRbKwzAPqXRnHDEKHvwpCaMOQURF7LOOmEUPLvyiWy5NxzHFo34
	 212NY1Gt5H70oAFkisL2BIP1jspP8CpA7n9bRBaEEaix5tcxIDf3TnbpTXder6ifnZ+zN
	 4H9LHULdTuKZYtilanLNxFzIRMjVAJEDuZEpwdE5Y+K6OcYgB6J3CJy8wv75zlbYvYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942329;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=CZSNlI8bI3Y72fZ3MeLX+Ao4DU5YHuAWafkAVZjcs88=;
	b=cVvbRjKXbL98YcUZC2yNDlin7F6DOR6kMpinjTnAY2jYn4TnU3RuXyFCMMK+Vjb5k4Yn
	 kAG8JqvC4v/WmmyeiRfjj+YzaXYRJg+7KcBUIE4fwamKPX+w5g/zIDK2oFsMgdm7tUyNG
	 gYSkEZPN/0rhCZrrcriYpmwiSCW9hXxoipRIClyCB9ILh0t5O+4hbLK07mA4fuCZMqIjN
	 I4EFGOtoIKFjH/bqZH7gb2/z9x71OzNPdnjE3DB0MR9YmTQVWoFDYIJP2hJo4qn2aHioW
	 Jda2mSjG2j0qijjtDFFNH86ELARs72TumL1MBdbKRyf/jNtcZOZFxTax/6i/h2Sis+g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942329;
	bh=CZSNlI8bI3Y72fZ3MeLX+Ao4DU5YHuAWafkAVZjcs88=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=GEzP/8nwVp5Ncj2SW45VuwfESIJA2mJYWvXwHiyRVt7esXdLasM2Lj02Z8QLikRyE
	 nYI3GJPUKq2dSEmxV3GOoJBBAK05+d0w7QGQQTc6jg5y79i2XVdW9ZLXbb71F2GVFG
	 zZyOIK/WXENgSwiSjfu/D/jzmUjmtsYEOxc8iK+wzepas4F/oaB5O1cy5HFNXnZyBJ
	 EKqfshaFa5IrMcJq5PPh/22hliO3z4WHOj0FzHEqCFtDN714NW0XU0HxrNhwF0OfGu
	 Z0niT2P7WdRWWuldJBeYdutOT99W/GOzPUMdlaElE/lMOyD92lE70LlRQmB6C7GFr7
	 nybJxhXhabteQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 13C0640BD4;
	Thu, 10 Dec 2026 22:38:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 03663364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DD59740662
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 27pi7Ao51lMF for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:38:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EF13440658
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ME/vSAsV
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EF13440658
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:44 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-864496f9cffso37216a34.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942324; x=1797547124; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zv6xWouN2mCOO7QzmDpMkobRZ/pYTBOalCYbZO7wbA4=;
 b=ME/vSAsViWodaTBm2kUFi3wPHQG1aKKGkMq0tMJGSFHu1nb5XeNFlzCLslO60p9mqD
 LzSsxcTIUuWDtIf+x+VH3fP/yYvQ/wKpoA1iZt7/kAjsoISCnO0sEzuortRqvE0Bpyym
 AaFbmK0pV4+36KNkKghz31J/Z/eV/WXU94exOw4J7R7VLqe4l+Nn7IEfgQZTcHWK3yly
 bb3JA1tRBVdDRQuc3S1Ial7bG45Ve616r4edChYotSBRCaR8rzU2eYYKvct7C8hdRuNr
 nE2+xQVPkPUa1BX81ab27UAhrFxSBBLCVrMHhVTLLYcdwr0vcKEfog6uX1JVjswZ99Do
 I0qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942324; x=1797547124;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zv6xWouN2mCOO7QzmDpMkobRZ/pYTBOalCYbZO7wbA4=;
 b=itnA+D+Nm53bKl/79g5uGWVT74XPMTSLc3YY5kATBSED9JJP1ywKWfwpSrkvglJTNM
 DxPLEpgflEahd9jeiEbbb3TgUFwlnUs1zZ2cBvGPq51q8vBVTxQyMFG+pKXjt9tsVorW
 qp8V0u4TkrynXVzlH9lEFQKItwOJHAHumlNV4fdVyCWLWW4tOP/rsvIjic5korvFRmrP
 AQl5y4zqlfMnidwYn6/K02ut/BNI71CJxKgFMuSXraMo78SJk8tPGmYFjh7wzt3BCtDG
 Lje0p5p/Dfthtdx7SncxpyVX1Z7uR5N/ZwAJCZHb7Zq04X7VfVxj0K4pN4IuT/pAPoB9
 IAuQ==
X-Gm-Message-State: APuU4Z+afBs7YB8+Ttsxp7PIh8bjSxFK3YDSS14ZRdU23E8u+INyirIX
 wTY5x/Es57g7igFkC77K8QVAOuwKqsDsZfLH1cvoahoD2rVlkwG+Ks41Qta8F4gSLJw=
X-Gm-Gg: AZFdTZcaeBPIUTtWgdQ80NA79b/fXDmBH/CLme93GqCE8L4zQICDQPsn5OYZ2dDzriN
 MuvJtvMFn+bzx3mUNKGJ+N604vAD8e0Lpzh5ijuLcDRjD0DqRuZJ06fReTCiwqG926+YYGldjMN
 BAbo3335AwQ5ZMyFDBLHPRTpSbmZCI0O9SD0MvSnnMX5DDe713kbE+rYvSrWeWTmlui+cOa2R2c
 TGtUA1FAq0skMDjI9FYQdpFYeqodjgVEVRQrWhVXX8BtEfYx+Qp4sjc/v0xlMW57NOX6ipBDTs7
 Qy9+XaOK1kyvdTQP11dvEjSWTvl/y0C4Ck5AUwMGibB1oIIYly4U/303xR+3JovOAOfC41LnIae
 WnGWxvL2RrtcC2/ecSAOkRVm89V/fkYRwiiIaaV3wAfX+79sg7O4Ld0USPG8Gsxzn2O+ZgLifn3
 rC8upqjN/hMI16aB6rh00fqb6yzJw7/SYqRBI+0D2spJ+qLsB9CSjzJJ/LgF4vXi8T/prDNBy+n
 JVM7xeQa1YQyt7yIStiq9ovTX1t9rHDX15XcdCmJdlpspydcXpgEv6kYOjternHeuW5GBacH1OG
 LeCwUjB/pcRwGU9tSSDcXogze08DOuG+ACP//YKd3tLLYTW80zqDCOvPzx/f5W/Yx7+kekpmpn/
 v65+ogliWIUInL35OgoTzYALhYAv8jFUJWgS7zF647j/SPXKL6KbdqvcgbInpZKszNAcU3FO7Tn
 0AFJKdP1gfv2MEzdYAaZN6MmSRDPGTMQlj4rBa5fpUbtmvIvYMwCXsKSbOOiRigI63lEypmrLFN
 cam+Es8EQQM2k6soWNHXVxt
X-Received: by 2002:a05:6830:450c:b0:862:a575:22c1 with SMTP id
 46e09a7af769-8645cb3dd87mr257262a34.22.1796942323751; 
 Thu, 10 Dec 2026 14:38:43 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.38.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:38:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:16 -0700
Message-ID: <20261210223840.3536640-2-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-argcomplete: bump to version
 3.9.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-argcomplete/python-argcomplete.hash | 4 ++--
 package/python-argcomplete/python-argcomplete.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-argcomplete/python-argcomplete.hash b/package/python-argcomplete/python-argcomplete.hash
index d75f8243cd..6726e749e5 100644
--- a/package/python-argcomplete/python-argcomplete.hash
+++ b/package/python-argcomplete/python-argcomplete.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/argcomplete/json
-md5  f102d62713418376c495c2f4258904a3  argcomplete-3.8.0.tar.gz
-sha256  0114d634013e11ac92cc329b3a7d886c3506e98ddc7bb23c99b1782aacc8b8bd  argcomplete-3.8.0.tar.gz
+md5  0e905a2671c30d70267945e4559ece3d  argcomplete-3.9.1.tar.gz
+sha256  d69812b827ca8e5fb8fdac2c2732660f23bc5aa79ff2311379ae4d0c547abbe0  argcomplete-3.9.1.tar.gz
 # Locally computed sha256 checksums
 sha256  0d542e0c8804e39aa7f37eb00da5a762149dc682d7829451287e11b938e94594  LICENSE.rst
diff --git a/package/python-argcomplete/python-argcomplete.mk b/package/python-argcomplete/python-argcomplete.mk
index a9a1d0ec9d..3473b71af3 100644
--- a/package/python-argcomplete/python-argcomplete.mk
+++ b/package/python-argcomplete/python-argcomplete.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_ARGCOMPLETE_VERSION = 3.8.0
+PYTHON_ARGCOMPLETE_VERSION = 3.9.1
 PYTHON_ARGCOMPLETE_SOURCE = argcomplete-$(PYTHON_ARGCOMPLETE_VERSION).tar.gz
-PYTHON_ARGCOMPLETE_SITE = https://files.pythonhosted.org/packages/19/0d/ca63f1b8b706c70590d0a4acc9c3c94ea8ed4dd9c83b4f7af195868abe76
+PYTHON_ARGCOMPLETE_SITE = https://files.pythonhosted.org/packages/5b/cb/cfe53c9a30fdd57bc0bf69b8b25cf3f7b136e871ea381282cf8a77c3da3d
 PYTHON_ARGCOMPLETE_SETUP_TYPE = hatch
 PYTHON_ARGCOMPLETE_LICENSE = Apache-2.0
 PYTHON_ARGCOMPLETE_LICENSE_FILES = LICENSE.rst
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
