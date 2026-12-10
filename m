Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461C3606A325
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=a37Q9hHu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLA/+ZPI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 238B282033;
	Thu, 10 Dec 2026 22:39:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ikXNDT3J9IS6; Thu, 10 Dec 2026 22:39:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2D2AE82024
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942358;
	b=XNzIOqFswAO93SGR+przXdKCH9ybcQHJ/0xrBKCmOp/F86l3d6ZOP/NKDuyVOvyhqCOn
	 eGJUiZYDBe5qm0W+SbIVBLNyOLUd+XXnb82Czbdn6cK5j7EqivLmEkzm9164D1t6NVCpE
	 /YVJRb7Q7xXGPFj0SygvmdwF81OBpLQnXfCUrn3sM31IGoS5gK27KzxQYZX5Ol+rDpiDY
	 tPr0FK0Yrs2jIPq47IdB4ihvIPdInJxQ8IGRTnluDPiJfgxfgMbaA6eAWYUPJsAheF6S8
	 C5iyniHjr1XfCwAb/0qbOFEwwkNUJD6YWnkFnxYS1Chhbx4ZhlxOh4C83yIUziwF42w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942358;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lO4edZlBRYDA6StoVmf1+7H/XBQ+lO5vT/5G2dklvuk=;
	b=XjlYFpH/45z1YNy1ZRWeCOZBMKfDBEa9GAdMe4bNb6lRlFsoLW139BJDD6N55lTBXsQZ
	 Kz1vfyTIYi0l89cXTjgoC4Xc4GZwO0BlA+EEK6d+euSDm6dr5BKWsFCDNmPTFy/+1FBIa
	 jN4Yse97+N1Ifw/L+8BNp3lIR0eaIRHkAUN8bNt35h+1THoInHsC86oRqYQhS1+RGLoFN
	 jQp6nZ5RuY9e8jRNRd1e5YuCskZ3DkgxuxZ2i5qGRC8KMM7eUAJQlD/lXNIqoZQbboIki
	 kp4LuHFh+NGWAQkcxg3e9ZxLj3eG95Qn2OjZ4KvhY2qDDwGbx3TZlxmEY8VzyH8BC5g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942358;
	bh=lO4edZlBRYDA6StoVmf1+7H/XBQ+lO5vT/5G2dklvuk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=a37Q9hHuSiRT3ral5WKPDGgfpFfWBKzC04noSuMiaRorYla6zypB0AqUlblDQQ0b4
	 TER1u6gsZPfngrtYVQojYnP509oTlgqvNgrOhnQjkNbILNwW9IwpIjClp+aY5JpCRk
	 /fcKysMAFw6q5iYriFvJOMskITidJVYoYndBxx7PiYTvX1PUfrRTkLaP24ImBwiqG+
	 3Wt8egaYOi0zfn2TLFuHSq1P9n7XTf5dy6dGAcelGfMyONL1cXppU6+QIR8jw/c3Kd
	 aS6ZrXTa4txkoBVT5xK8ht6MKNW1y/Qn1JKBzO7bAG+HUeRbf2JVyrSrUBfBBr/lRX
	 TUKwIwdDwdcig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2D2AE82024;
	Thu, 10 Dec 2026 22:39:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DEAC7364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CFF9140662
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dsPTU6TfGY50 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E4D3340149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2b; helo=mail-oo1-xc2b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VLA/+ZPI
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com
 [IPv6:2607:f8b0:4864:20::c2b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E4D3340149
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:10 +0000 (UTC)
Received: by mail-oo1-xc2b.google.com with SMTP id
 006d021491bc7-71b0d330acfso65795eaf.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942350; x=1797547150; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XhOKdQ35ex7JkGr9o9YZ2I+BJExEVYpCBqy6RU05BzI=;
 b=VLA/+ZPIko4GQ1C4T2DTKJJVEAnDQ3OBnmcs1URgZf/SgwhC9GKlggIqNMA/19aHmv
 /u0U5Q/jlOzJm8hKaeXNCerID6yqirXs4Z5NMJtY3MOEz3L+jo3imTAaJJNxjqbZM1IS
 S5fVCkJAGnOooAUkeeGFGQp8TFi7LffpynBBwo0Pavb4Ut/RGIqwgxI+hkeRoJFZkadL
 dI5wa7/q5v5tsBmXgbfb74/Dvw0BgXeAdJsEkCzSfBp73/BrMidkXy7puBOJfDuwep59
 PBwDOvyGj3wI5KN8kpitUrwt9VKI7wDXPyJ8X2kCCA/qMOe/ee2YrP+c3r83Z5V94Bfo
 J+dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942350; x=1797547150;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XhOKdQ35ex7JkGr9o9YZ2I+BJExEVYpCBqy6RU05BzI=;
 b=GaVBP9dFHt+bI6Er7nyHoNKsUDFD0N311nJvvDyruoDvYBB3TY0VGoviq1MAwwrDlr
 fxL6c2GqOBV5+7ZpdUtIZytufMt2VTJ/I4Oe8seEE23EuOsa5SmUC9wmgpI0Yx4C0HbV
 ++fpHZLdYU2TUNa0XbuuGrI315sJulmI7aB5e2nT0eIj3RA0FNiz97lZyps8BaSidKf/
 7bEGDZOl5M0gzN1vByedzYiFs3sicHrSsijkSyDWnvNGSBKIEfPSmpvo/uM5S8xuUL7T
 PjUD0jwBMPt38nG/FZQGXYA+85QRJuanSfRWfhUx3bq8um6jk+/oIC9okVXu2Ni44e5K
 LrEA==
X-Gm-Message-State: APuU4Z8rdcoFqLSq+iP3elNrfI+5LSbP1zvNi7HHAyWtnGv1GO+AwrbF
 eeT2+87VzO6QgJIlFcJukGrOmO05Xh9m5e4ccW5Sn47CxKbmd7dK4yijtfebXMqQgiI=
X-Gm-Gg: AZFdTZcvtSQHXYGv1/zkEzP3jd5ztr6RaqYWOv5H9Kxv5W/OzhXtdCFGbrIsrx9L6zz
 WuXyB2bapFohXmubl1fXYBpt58nw6JKl+7eRlsQ/7zQ5jMynN7yvcc4LKKDbCI4GMeWNkbE5GZM
 oOuEEC8KGvv8pNOyMa40f1e48ABJW/0UR14jMYONc1I3et4Uq4ukIJwOeaU2/8H6j58YuOdnbfu
 JWOMMEHxXB9UCj27DZK4r3dDILzlbcJc2Msnouts7VaWgtgfD5wFwnq1LOEuaboh92A6lPB5pH8
 DooYBGvqV54e7FDrZKI9iDBLx64ZK6lTsVI/GKZ/33AdbhOJaKDMySQsDq3i5i5GcCCxSHSfkXv
 eTtflHjsLenPZNu+aeehHmzTNtkxDaE9u9wSAhk9XMlLqa/nIXmMAoJKQUbgp0Q1oYkMUg+DWpt
 I4iFqxoChk5vImaEJDcQSNXCEpJJHzaZMRxVopW+P3F3TDV5CcmruHJqg1jhiyhRkDkAcyTk6LZ
 uWkJRu9KeZADmrtNcPJd5FyFI5CtK+7V1fd8RpuEdCuxjgfz0E5DBQzQPYDfS9GGTzK5+aDct/X
 igFF1XYmkWhw4My2PmwOvlSIh+wmUYZfX3QJtn6UnvF5MKd7NC5kpLI0UTGChXrR6h4vE8nNJYV
 J6VX3IFT+df4rqPAEzD1LOGZqIgaaIzaufql1kDFBL+szpfbCnxrCga/TKskNW2ldy8F64Yh8NE
 Cnw5dMsnAjSeJK8uwnYS8QakOKQ3kHs/2HLbaGRlySKwQVCPmhvxzKi8vLIjyCPB172qzKDUDIQ
 8SYTn9yDzMZVdZ5lBn7eIw0
X-Received: by 2002:a05:6820:6ae1:b0:6f5:a844:b12 with SMTP id
 006d021491bc7-71c4c782d3cmr511755eaf.57.1796942349771; 
 Thu, 10 Dec 2026 14:39:09 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:33 -0700
Message-ID: <20261210223840.3536640-19-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-parso: bump to version 0.8.8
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
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-parso/python-parso.hash | 4 ++--
 package/python-parso/python-parso.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-parso/python-parso.hash b/package/python-parso/python-parso.hash
index 021e53e2c6..d0e87f992a 100644
--- a/package/python-parso/python-parso.hash
+++ b/package/python-parso/python-parso.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/parso/json
-md5  ffbae6a466724074ccac6a2823cd1afe  parso-0.8.7.tar.gz
-sha256  eaaac4c9fdd5e9e8852dc778d2d7405897ec510f2a298071453e5e3a07914bb1  parso-0.8.7.tar.gz
+md5  5d22257ccb4cfbc514e7d74c22f01a22  parso-0.8.8.tar.gz
+sha256  8cc31cc3fce25a75343bfa1bbb4037700fb9f695a6c4c3032b3cc4a53d1b996c  parso-0.8.8.tar.gz
 # Locally computed sha256 checksums
 sha256  fa67973073753d17624caf8684d5ee816d70c89d912c5bca7ca0f08e7b150edb  LICENSE.txt
 sha256  9c1e620a5cf8e74fe81c1fd4c55e9cc0b189fc04e677cfc7ef915de746c3f59e  docs/_themes/flask/LICENSE
diff --git a/package/python-parso/python-parso.mk b/package/python-parso/python-parso.mk
index 3622c9bea2..7e09e99a8f 100644
--- a/package/python-parso/python-parso.mk
+++ b/package/python-parso/python-parso.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PARSO_VERSION = 0.8.7
+PYTHON_PARSO_VERSION = 0.8.8
 PYTHON_PARSO_SOURCE = parso-$(PYTHON_PARSO_VERSION).tar.gz
-PYTHON_PARSO_SITE = https://files.pythonhosted.org/packages/30/4b/90c937815137d43ce71ba043cd3566221e9df6b9c805f24b5d138c9d40a7
+PYTHON_PARSO_SITE = https://files.pythonhosted.org/packages/ff/1d/073adceefd3968825e8523143076c24a21046414d0079b830ae5474eb7cb
 PYTHON_PARSO_SETUP_TYPE = setuptools
 PYTHON_PARSO_LICENSE = MIT, Python-2.0, BSD-3-Clause (flask theme)
 PYTHON_PARSO_LICENSE_FILES = LICENSE.txt docs/_themes/flask/LICENSE test/normalizer_issue_files/LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
