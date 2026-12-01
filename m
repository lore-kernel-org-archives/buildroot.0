Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEDD606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OG02sVZQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phF3MZqG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 59EAA60845;
	Tue,  1 Dec 2026 02:02:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 46wQmZZptEy2; Tue,  1 Dec 2026 02:02:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 64A4560836
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090539;
	b=Vj8N2gucfeqpRFXIY8Q0D6RU+D/nFrXWYJ5+Z/oEN6UWe2lo1N1lAMrc9yjssHSjYNPh
	 nnuv62rTsj8VOKEPclc8y1Y0X5ITAfSnAfEOz0NX7g9sJTaNQQ0G47i1v081F1Y88Xyq1
	 yTw78rAJ3h7HTdmmi8V9Gm+ptfADpxlF9v0LYTSQYUF0QXNen+YYq8XsA3p8u6wp2qXNI
	 ujkBFmy+b8klkWGfooZb2OunGII0Cj1sexJ1YRCuEVCgRqdeZ0ruEv3zHHUzWRbJvVFIz
	 uqom3NhOfsJnv1tH6a6FRm37YN3Pud9si+smOABJj54tXz8XOJKWGrT/JZjbJvqBW1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090539;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=bhfUNXFICiBPG+lTDNw50Iap1ztZbP1luBcZ47vtVTo=;
	b=MJZ9AgUpZl6yLbub6BrmnDV4ZEvp2/n1ORk/3f1ykOCeqWTiKux9mYlAsG+WkRy/EV8/
	 xoHvv9W8W/0IZt5rJHW3B2JvQs7QSuLPWX0QVku6zu7xuCONGqTpvqJVZTSMeCTIxUn5S
	 mf4jmI4WRCSd+8yfSA8ybauXeI9z/TJNW+sZMHOs48S6fZ5+zCR8QuIduSmfLm9cXXfyt
	 QOUDds1ARB8+OoAUgKu6npjI6wwmEhZh+/pt1oSEmz5tyt9g+I/m/1QIE86xy9Yctw160
	 gzKbNVcV3m/ut2a+v1Pg02HQUnGHgqhl9TVREat/mW5sdqnLtD034gUGI2r6HT51P8Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phF3MZqG;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090539;
	bh=bhfUNXFICiBPG+lTDNw50Iap1ztZbP1luBcZ47vtVTo=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=OG02sVZQCtcVXq4f2B5O467aii0fCmay1ayei8vb/qNrAbWc6HuIoS2S29iXCY++I
	 N7uzgArs2bPNUtf0YnwnCv+xO0GD/hzOlg1ersQzVrb1LkL1S4kYCy2EdzRhgN20Vc
	 VL2HdMBgUK20jfa9Q2pooIqTvlH2mYHMCGcIaxV/3Bw+I1MeJelJTdjO4LjQcIssEu
	 nG5IZsLr7XxkYzlqn0CHnwycKxCBq/2SwUdR58w2qYSC3BajHrkjvaqKQy9NIJbCio
	 X6WVUBHy7WSc0YNuiR0cbJLq+p0BR1CPr5+3GGUxUdS4XCTSP16ZOosK/I4mxtbXQT
	 9QVa5ePtPAkpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 64A4560836;
	Tue,  1 Dec 2026 02:02:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EEAE6285B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E115360840
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E_GRhsMB53IQ for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E28C0608E8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=phF3MZqG
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com
 [IPv6:2001:4860:4864:20::33])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E28C0608E8
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:12 +0000 (UTC)
Received: by mail-oa1-x33.google.com with SMTP id
 586e51a60fabf-48e94879f02so3594745fac.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090532; x=1796695332; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kYVNtemrAjgyBUXzY6KaABfznqLMu3jyZ4N8cxIrdiY=;
 b=phF3MZqGIb0C590+t3JMfBThGTGBE9Mj7pPslZzGqSAOS/hp4wc417TSi79m0Qx2Db
 PjjnF22OcoeNIlLl2O4S8JqwuA/C0Vsdf83luJlakpqLPo+ef4yZKhratB1CnA6s+4Lg
 YM1PyG2UN7FzeeRtNSbZdjmuD5wX3/Sw15WHx9NfrOnVdFfoEhaF7DxAs48S4Tamo6K1
 akos0uIqUjVJAwZ03CEPmtbXoJ011aJcPSCkkFUC70hg+LeyYZHn4ZyaLWYwwkVWI3sU
 il0vLRZAjvPiWBnRLj8cDNAyvrgE8fTWPKddpZziec2a6JpQyPvvpQuq7YTHNXDl/jlH
 gkCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090532; x=1796695332;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kYVNtemrAjgyBUXzY6KaABfznqLMu3jyZ4N8cxIrdiY=;
 b=P4cWfTmR6COlArrcfuobmsBu/HZnVLjzWrM7lVE8W/ZbT1PB03B3rBSElihAcXdeSz
 numim6PgaHTnihnWTeN5gPcnc11jWtQGo7OPvG82cYqNcs+bNlm5xnLrb1PQKPMqjUz8
 zykKFj0eCg2CqaqqyX5yBjNkV+jorNpc9KMxxlhaPossLbhCqMujNLF1RjjFLVhRQ3L6
 Rzjm610+lEHZRIssWhruef2BA12amOoejjBVvkOFfR4fr3rFgrNBs/yawrYk4Yrs1XBM
 fQXfzBul156ASA0Nx3TKjsBA3IdNQ137ywCz1IsVdclCrFMWaAouwOisHWI3MJZmzhCo
 DCbA==
X-Gm-Message-State: APuU4Z8/A6M5KzJn3b8y3M8A7k66fOM6h5pn1+KdwI3V8Zxm3Qeu/eYe
 5WWutmc1KU2MqOjVZo+FzfNkfPRi2hcm5nbn8eTZxQvNHG9NDttFIa7bBTS99/IlcEQ=
X-Gm-Gg: AZFdTZejR/lvpF3XAa4sVd5XniFuniZur92EbH8kWEt9ylCNooQB9oB+mUPJNe2BKKp
 vanxCrp+/IKyQ1/fncFjOuPYQYLx+lFC7XOPtsnqyAUiC1dx4v4rGmZnbqkD1nnjfSgWjX80VQT
 XTuX3dVYShg2Cnlt9X1BaV7kdhhuvWvVXx+ZTPxcyP90Q2qKCXzo/kWoHTdSpYz6szXmen7z8rx
 HX+ySmiXDcLA0TmrcBwm29EiBx+iHFFR3WPldulCa+zDXz22rHu4ABJbFGs/aVF64a6I0MIydek
 C6SshLFNmFraqgAvb+zKn/8HQT66YQK8sPYmLQwLZY4YpHryY9cdfW/wCtGTpp632uOFJAGAAwe
 bAbeXONGmYSYmJBS3Hx04BFJsOzJ38Qt7ofMsjNNnRFXIWqljgVZFnThPBpZNcOaym0RSO+fUu9
 Io3iM5QVdndRbAOohLZ/f4O0iPXoTUEOTZVH69wliDwOW4s0y2A7jQgoO60cZ4TWGyDjlACdIKj
 TQQ8KAGo7iVbuoqrDmUAtfjKMCSrCc9d5s+hobqf8lPQkMCjtakULxhMIuME6Alw8tSptLMc/9u
 RRKp+LhZalsI9eZuDYl70GTbjLd3c2Jd++Jq6z95cOmpTC4yQgRPL5IweItdina4NrHPbRZhgjL
 C8Hnf9MsHmA9PwIGhvzhBZdZ2rJdJ6+x/PyNAD/DYXE4Zfcwzg+7KMrWNOEI+cefd3x3Ccur7kf
 OpIuHiVDyttQiUXPCx+ur6Q/H+wWYWkMQy7PSuzAqX8l++J5ClXpYkPlLrOnEovxv4cvNoqrsrK
 Vrr
X-Received: by 2002:a05:6871:d212:b0:499:c305:9dc3 with SMTP id
 586e51a60fabf-4bc7d75dda8mr31124131fac.1.1796090530915; 
 Mon, 30 Nov 2026 18:02:10 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:58 -0700
Message-ID: <20261201020116.1873731-33-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-nats-py: bump to version 2.17.0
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-nats-py/python-nats-py.hash | 4 ++--
 package/python-nats-py/python-nats-py.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-nats-py/python-nats-py.hash b/package/python-nats-py/python-nats-py.hash
index 6dcee7d8d5..9eecd10584 100644
--- a/package/python-nats-py/python-nats-py.hash
+++ b/package/python-nats-py/python-nats-py.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/nats-py/json
-md5  a36b7917297bf3fc5a479f19bcecb43e  nats_py-2.16.0.tar.gz
-sha256  1d137ed7afc9b59033b3199324c6237df2016a5091935871344a787eba6b72fc  nats_py-2.16.0.tar.gz
+md5  71fc099f9dba4e4e76fd88cffa932764  nats_py-2.17.0.tar.gz
+sha256  d231b0915567777e283b3553dbe6b35df450c9ffaba65c8a6ca11e6a622bcc07  nats_py-2.17.0.tar.gz
 # Locally computed sha256 checksums
 sha256  c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4  LICENSE
diff --git a/package/python-nats-py/python-nats-py.mk b/package/python-nats-py/python-nats-py.mk
index 77b3184ab7..01d5949c07 100644
--- a/package/python-nats-py/python-nats-py.mk
+++ b/package/python-nats-py/python-nats-py.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_NATS_PY_VERSION = 2.16.0
+PYTHON_NATS_PY_VERSION = 2.17.0
 PYTHON_NATS_PY_SOURCE = nats_py-$(PYTHON_NATS_PY_VERSION).tar.gz
-PYTHON_NATS_PY_SITE = https://files.pythonhosted.org/packages/2c/c8/739b72c9201081e48000884d476231873ac82f7247c43b33823eaf3c0bfb
+PYTHON_NATS_PY_SITE = https://files.pythonhosted.org/packages/ad/81/bb848a2b1a78e65be0a1127c6b3554fb3dffd9106111a21f7a466ef032a6
 PYTHON_NATS_PY_SETUP_TYPE = pep517
 PYTHON_NATS_PY_LICENSE = Apache-2.0
 PYTHON_NATS_PY_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
