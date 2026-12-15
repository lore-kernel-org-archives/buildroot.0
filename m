Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65F5606A31D
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 15:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=b3cJdeJ8;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=AeoGgqiy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE6D8810FE;
	Tue, 15 Dec 2026 15:49:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jl448SWPf_Cq; Tue, 15 Dec 2026 15:49:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BBFD380FF3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797349778;
	b=cPETIBpGGMaZkM2OLhsBPpi2gP1DfTyJl/+44dhPcIVcMzLPxUwjhjnCkuuUezWuxIhT
	 auxwpSfh7yPEsVplIyC8DUWfJXB6jkIeSthfrQoEmMS023v75cwi51g6VleFHkniq4/dw
	 hXphhSkjHQ+wLV+RY8BtZDaiE7zNuRR+wejHjdMRagjQG4TiZ9WO/CkGCVuCQh1XhNpd9
	 D14gl9hXEnEf9rxZvJ7qTnRdB1ZiqNgCtpjZKLbdhBFPhq3UnkQQNcnuOIzKqAY+Uvchp
	 uNyx8AUWBQHAxeLMvq/7tJd59cyqGPAzedAENQO4wkkpfAGftq41GSUQps11dLG++uQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797349778;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZzLDCunukARcs6bfAfkSTLKTHFk3aWz9vFdK8ATnWys=;
	b=pZKdo9mQzEM9q6S5nNyNoRKNo2a7OHCQdZsx68qcL4u3tMyPjolSl8Nr7oRf3rTI/XuL
	 ZJGxgw/woQ3yTdJhNhTSi09HPSGpbBudQsangAiQ8uryZS2sghEmkq5jfleSXLmtHnJRd
	 rADcpwdiaH5Lp6toRqD1yEzFkbDx2bhyKtep6zQHp4t9xUr6B6GyF4Ngf4jFliegyZRMQ
	 +YMfXDIODGfM+qjs04XIp/B1rDa54smFMlgnbK6yWGyBhhsgaNOZJY9xakK5wRMKzGIMr
	 z/mPgLsMTaGR5ykvVRnLuVHnHGVgW0W7qLXDGQLk6cqwBC3vMVUxNkfegXm8o7Lv/WA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797349778;
	bh=ZzLDCunukARcs6bfAfkSTLKTHFk3aWz9vFdK8ATnWys=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=b3cJdeJ8GR1XUQ9trsdwsuDVvNZqSJuW+rHuXsvbcoL93BNDsY2rPqtFToVye50RR
	 zjbDesir/pnRf9Z53Yx/wGy5GzwLtTZO9wvUFc43ZZkCejGiPkWJ2oRTDK4HhkWfDm
	 rB3gydlR4iG4lbaIEvBf/fmc0GieGC8agBOZSC/LP5Ru3+mWxbXGxBICBV4+5EWcgb
	 wediRc+iwlRHs37qCBGqZ2Qx2Q1LRiyH6j7nBXD834E25ApjOLkBw5/uyeiRpEH9OL
	 Pqp174BKE4xEpwUUwnQRzFNTzgtSGSm3j72jcVP3D/PANGJe0hoXJmwyexvE6H7Qhd
	 9fCnAqg1ZVVlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BBFD380FF3;
	Tue, 15 Dec 2026 15:49:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CE8D1364
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:49:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BFD7E4061A
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:49:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XpUK_R3poKg2 for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 15:49:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 65A01405F9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=andrea.ricchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=AeoGgqiy
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 65A01405F9
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:49:34 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so620807f8f.2
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 07:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1797349773; x=1797954573;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=cV/YJqmBwP0KLT3WcM+fLdnjEVoMeDpfvVwJf2mzVkw=;
 b=AeoGgqiyQbgKXWzzbcbCYW71nvVBQflwnuGcFq98EWIiXwLerkjeYqNFUe0BM/nWUD
 2IDsIw/BUS4Cx48b7XOjaO6nmbIQnVVwQQJc9kPrJV94g+NySrNJSZoNySLPDMb9JeBv
 mokPhgkj6+kxiSq8MFTPY+Z2foWKXdYrPuU1w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797349773; x=1797954573;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cV/YJqmBwP0KLT3WcM+fLdnjEVoMeDpfvVwJf2mzVkw=;
 b=puM8pmrhkpYi5uLPAUUiQ8iniDGetXOc9jkQvldtCnqd8R747oGTbPbgeNCBE4KNDF
 uQRLIVQRuC1dWn9EZYdvwjozbA77ITRlrMVQ4F7CqKLG5ABxAWE4jGKRnLEf5Gfv8FB4
 B6/d7Njzod2lH93dWTnXiIyyug79dvdhWZ4x0lGO7bSku3zmwqDQRv/clFRpE8lej8VL
 gZtKEG/Y68njHjpfYD2HUC6opaT1G83hfIb0IO7N1FqdWBjBeSb8KrxqnIbG6r5exFrk
 r6d+xJA5OGwxI1yZYECd7gfl9682pt9UyNMG4hkIHYhIfbi8rpI6+lJsZMifl0fN3KNa
 RGlQ==
X-Gm-Message-State: AB4q+uF36vhJlcsQVib684D1bjscjr7UEuc1l46W7D2HlQcOuJ+Dwe31
 qwry8/a5f/WA1X6NVUkmR12Ia0iNhfiA11q96t9KDxPdVewwvii7O2m/gszPmqIjI8QuPul75qj
 2xLW+LfgDYw==
X-Gm-Gg: AZFdTZeB3a3uK8Ju1L5L36r1cvADgQB0b5VaKmbTBq1SVJ3Gbj98U+gJowj/83kGYF4
 bQaKGPO7miwXAuQFa0A7Mfe3J1O94Db7NOTxRGbPJQF9fF3dBY5eaka9tM/IScrIZLYEbyHTGNe
 WstOXHD5FdDRZ1bQ74utxO5g25JduWBzOZ7Q4b5uHI3gzgI+HsarrLvj1EgrrIDUxulRY75vBwM
 nO9XcJwo4n2MGwUf+i16sKWKp/ctWKhdFUsTLCUHMC+usbNbzeMvcgNl3vinTdWY7rgxG9EuC2k
 PwGosqkI+h9QrwmvODWBG6qZvHaVnKXUYSqrgauCeud8B9W4uFJnuhPxbkMh9DAvFwj3g5RLb6n
 BUulHd8LsYdVgqUIzHylWpIDh6iiyQeoz+dt+TpXxTXPGqd80MV8NIdQBeoDbWlQPWhT75jWgkg
 Q9teQOp1gdkyWoWts8qS3TJvVDJdtXd3yG7cIuaY49sNV68RRm9+NboLdlcKJU5/LFGGkero7zL
 LIx3CmV9mBZe4wNdlZbkReokRylENiTr4rpvcPmNGR5dyxcdCLyp0L12vX2E+2plRTi5PRGP07v
 wVJ5PysMamcABS7dyrMTcL8m4Xftg4POtOXeLKKsyZvX3MVERPoAMrfR4VXmnWL6VdVhtSHR8yg
 ndcrg1E3+mg3n2MVBT/+s80d1WIqlF1Q5O3frgohpffcaAi2XZoPZsT1sIUyuPtZyxKJeAh1Fek
 mp20TIu0pKvJlK1jQODeLDS3gS1fRiW/hzoTjMboi1cZDhEp/NBwMVI9+jjA==
X-Received: by 2002:a05:6000:2c05:b0:4c9:da2e:5e99 with SMTP id
 ffacd0b85a97d-4e92496eebcmr4943923f8f.32.1797349772974; 
 Tue, 15 Dec 2026 07:49:32 -0800 (PST)
Received: from rcc-ThinkPad-P14s-Gen-5.amarulasolutions.com
 ([2001:b07:6474:ebbf:b022:970d:8460:bb8b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b22sm4278441f8f.13.2026.12.15.07.49.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:49:32 -0800 (PST)
From: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
To: buildroot@buildroot.org
Date: Tue, 15 Dec 2026 16:49:30 +0100
Message-ID: <20261215154930.113166-1-andrea.ricchi@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/python-shellingham: add dependency
 on host-python-wheel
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
 Andrea Ricchi <andrea.ricchi@amarulasolutions.com>,
 Marcus Hoffmann <buildroot@bubu1.eu>, Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Until commit 13b242fdaf777fb85fc3bf10ee77007816954705
("package/python-setuptools: remove obsolete wheel dependency")
host-python-wheel was pulled in by host-python-setuptools.

shellingham still lists wheel in the build-system requirements of its
pyproject.toml, so it now fails to build when nothing else has
installed host-python-wheel beforehand:

  ERROR Unmet dependencies (checked against .../output/host/bin/python3):
          wheel
                  wanted: any
                  found: not installed

Fix this by declaring the dependency. Both the target and the host
variant need it, since both are built with the host Python interpreter.

Signed-off-by: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
---
 package/python-shellingham/python-shellingham.mk | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/package/python-shellingham/python-shellingham.mk b/package/python-shellingham/python-shellingham.mk
index 7253774d..6617f4f4 100644
--- a/package/python-shellingham/python-shellingham.mk
+++ b/package/python-shellingham/python-shellingham.mk
@@ -10,6 +10,8 @@ PYTHON_SHELLINGHAM_SITE = https://files.pythonhosted.org/packages/58/15/8b3609fd
 PYTHON_SHELLINGHAM_SETUP_TYPE = setuptools
 PYTHON_SHELLINGHAM_LICENSE = ISC
 PYTHON_SHELLINGHAM_LICENSE_FILES = LICENSE
+PYTHON_SHELLINGHAM_DEPENDENCIES = host-python-wheel
+HOST_PYTHON_SHELLINGHAM_DEPENDENCIES = host-python-wheel
 
 $(eval $(python-package))
 $(eval $(host-python-package))
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
