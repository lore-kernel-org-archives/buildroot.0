Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08F1606A325
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 15:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k7TzTW4a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wbdi8+Ef
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B292C605D2;
	Thu, 10 Dec 2026 15:11:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lYP60G9obj6Z; Thu, 10 Dec 2026 15:11:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 452B960A58
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796915479;
	b=YiHhv0uuw9PSwHSrNoAtvObSMzSPIwh+RIW6AWjdgWF2iCRcltM2kylNjtdd2yNfWThP
	 tNcBgCrRUMEblcfZ9fueg15CPBQX838UyAFZU3YUnO4gm3pJcgq186lbHEpeRcUkOpkwN
	 LyGlVkQmovi3z9xEyghyPJEy05ALarhTpU3hFZIF/9Z0nKAAgJg63mIHx8AzGUID2R3u5
	 IOSjcot3+5nf00AGyuPQhr1ptmO34q/dg2u/g5+iDEotl9u7laoSozDHvg+NxZ1xXKhLb
	 Yx00CGg1cd2U6JOE1ybgaQX4GS80OXEuEY21VW84mRSELwIRdFGA0rtpQNRNOgm+IAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796915479;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=VSPxvgsPBpcrRpCrqtgoeK1nRvbiQPtlH19OygTCdXA=;
	b=XCDHBNW56DzKYww1ZMn4b/m67vOdzurD1uR6trZD6k7rlrPrtAwvxEzawSODhA/AhVvx
	 d2G81yn5vQ2rBiIgDug1WbK/jK0Mu71ZwZwiv8vDw8Xs57Jnxb9e4XDteBp1dMw7vxbBH
	 0oAPprJk/RBOPaOGeSR4aePOmAz9mUH8n7dPceLbaBHz45ItOaHIDjzTg7g33ZXDTGkuh
	 de4RBQHOn3aJwrALQH5tsNguXecrJ6FpU7yr9jT9j9MFYpXBm4UGTsyfAYTZsTzILFTAh
	 IBfGqMKFuQqiHRKbF1ssfBbWQQq4xB3ps+S2JHOI3A3AH9miiCjhj3dGM+xqIdnqyDw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wbdi8+Ef;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796915479;
	bh=VSPxvgsPBpcrRpCrqtgoeK1nRvbiQPtlH19OygTCdXA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=k7TzTW4awkLiXexbay8Ojx9PWKnjq4+59FxYBABqkmO4llbrt2CZy1MRlybu5c7vX
	 CmRTRmZyh9BePk5DTb4UYbnH+3WZWyIxnuFmF28f13kf4qgwGcWpH5juZeckuupgJG
	 P3VYFi4Muqab8MKgUuadTyB/4D2CQU+Fm+qYiSIbLiC0bl6O0uxOgn5TWftNjUttHC
	 4/K0fDN/R5dlDF8ECcI4uDh9vvIxa6acs5g4opvN3Ax4jSaSv3AIxpEoZk0/q3rx5T
	 Y7pPfpStVISYTVXFHIF2iCEexoVPF9nBggmU9l9mDwu395CkYmJWIG4W6M9txEwb6u
	 7Uind1Dfm91cQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 452B960A58;
	Thu, 10 Dec 2026 15:11:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D12EB478
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:11:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C3264605D2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:11:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 22jGnlXwozMZ for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 15:11:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CB0F660A8E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Wbdi8+Ef
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CB0F660A8E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:11:16 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso8635195e9.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 07:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796915474; x=1797520274; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6K1sCF8IfWC+l2ciXla0fsuTvYvFtHDfHOYR3j/QeYU=;
 b=Wbdi8+EfGjD/5CSJSwhTBY1a8ifj2OpTjP5W/0Eh3aBvUbe/bjJgv4U/MtK91JSV7m
 7cg8rll1V6QLbhqI7zzPp+cjoVtIkh9dEiFg8XquossGU2nCfBw6NJGOjadUiz/lipte
 2Ji1eMh42RIqUyh4OmCPr93tr1GjD9xhPlCBdfCQwepZHQCpUK095KXNE92m3/K40e2M
 +8u6RWk+T7ymJlZmSTO+1Nn+Krh4YParHQIdLFR4j/FfK97Vm+/HpKKrltly4BmQ+B+M
 yIrgXp06QAS5uWXZ3VK53iQqZABFD2XNOLOZFJn3vAjRg1213uXCID3mKMu7ZC+d+tIl
 ATcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796915474; x=1797520274;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6K1sCF8IfWC+l2ciXla0fsuTvYvFtHDfHOYR3j/QeYU=;
 b=FhToX1gp7rXbzJemRmVYHqcbQf6cADzqPzHSc9dw8BlNGUNzgGdCZlgGhDAI0IY082
 23mi2vxBufejlQPsQDG5pATU04smHWEXr+HOkXwA0vbDvxsoVx8ra+QdbN8JX3p8nlxo
 5G+sKx8579gMFiAMhWlIABv8g83jbWdPeNcvbOJY3MVnkdqVaSpKYU2P7r4jo5AJ+HHF
 /DbBHM6fdQOphRq3JIzEFnNZzeGJZiuWcdFxJvIHOpBM5neGb93xPGny1P5Ta9lPB7Kq
 odAbMJ8TIGfwUrnEomDXZztiBzXz5/nwdJMnupol1gNHEMZ0Wl8hsUUD+oVG320wPDW5
 s5vw==
X-Gm-Message-State: APuU4Z/0zT0dQwkoWXBlSPzB73pORRMm+2BZRRWrYu/V/qndsHThAaQC
 VWnzLoCzi77CL7sBOR2ZKwkKyIm7Us6g8LE+2pEQD5iw1MXc6S48bSUp0WhJ2D2i7WM=
X-Gm-Gg: AZFdTZcmeeke6K+0w3NqDGg5mXJLTeRBxOoWE9ghKFbQqIbT2D5VtgmKqYp9a9mXTG6
 45i+HaPyI398y+uWutI1GtUFtM3k3XlzQdh80jdFVB1GOS3rVmt0ebvGy6esPAiSc4CvkVkqvm7
 XxAUk42g69s9V1bGcY9eYrozVQ3NXln5FAqb0ng28zXZ7BWXFz1j4A6MNmmCcqlZ1qpsaN037tw
 IKdtnHxT+WVOOapZvY6b0k8BzyFoIZ96B2JLW2KfPqlgvj2s3B1pUCez7/KziOO5KbIWqc1hpFI
 MImuvfkxgkUw/oHlSG9SNn4vp6eYa8mKPIo7av5CBXwwsOy8ezjVSBlFee034yT5fsOYpnBSba+
 /7o5RwsaxCeG3YDVh+JEnsi+bN6o9q/32TGHJSze1DBN7dJUjS52tm9Bfwi8P+Tamrt1oszuj8a
 6pj+JRLQVNte4IvUFs9tcAsdn2OCjnOMjvudLXutf4wgPwr3Q+Y6K+k7s/b94mq4J0DQ4lJJNaj
 Q4/GxN5IqhQ8N7G2R+9o+kIIij3IATkpWfDJLRRtb1m5dwL+cee3FNOdxdNTd/xalR63Vf7fHj3
 8W9NTnkFh940mkz+JOUPchFrBXP5AarHK+9a1sJ5ni9r8AgRP1KaUgY91ZixQNgVlU8TSS9+
X-Received: by 2002:a05:600c:1daa:b0:4bc:1aec:987e with SMTP id
 5b1f17b1804b1-4bc1aec999cmr49027715e9.20.1796915474373; 
 Thu, 10 Dec 2026 07:11:14 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4d6e31sm63857315e9.14.2026.12.10.07.11.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:11:13 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 16:11:07 +0100
Message-ID: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209105712.154171-1-angelo.compagnucci@gmail.com>
References: <20261209105712.154171-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v7 0/5] package/python-pyside6: new package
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
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Dylan Bespalko <dylan.bespalko@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This series adds PySide6, the Python bindings of Qt6, and Shiboken6,
the generator that builds them. It also lets the Qt display of
python-matplotlib use PySide6 with Qt6.

It updates "added package/python-{shiboken6, pyside6}: new packages"
by Dylan Bespalko (v3, August 2024). Dylan is still the author of
the first three patches.

It applies on top of the series "package/python-matplotlib: bump to
version 3.11.2", which also adds package/libraqm.

Changes v6 -> v7:
- Rebased on master and on the matplotlib 3.11.2 series.
- python-matplotlib: the Qt display also selects qt6svg with Qt6.
  Matplotlib 3.11 imports QtSvg.
- python-matplotlib test: timeout raised to 120 seconds.
- DEVELOPERS: still no entry for Dylan. He said on v6 that he does
  not need one.

A bug found while testing v6: the v6 cover letter said that the
runtime tests pass. I ran them before the rebase, with Python 3.14.
On master, with Python 3.15, TestPythonPy3MatplotlibQt6 fails. Any
program that imports matplotlib aborts when it exits:

  terminate called after throwing an instance of 'std::runtime_error'
    what():  pybind11::handle::dec_ref() PyGILState_Check() failure.
  Aborted

Qt and PySide6 are not involved: "import matplotlib.ft2font" is
enough. So the bug is in master today, with or without this series.
The matplotlib 3.11.2 bump fixes it, with a backport of the upstream
fix.

On top of that series, the runtime tests TestPythonPy3PySide6 and
TestPythonPy3MatplotlibQt6 pass on master.

Angelo Compagnucci (2):
  package/python-matplotlib: support Qt6 display
  support/testing: add python-matplotlib runtime test

Dylan Bespalko (3):
  package/python-shiboken6: new package
  package/python-pyside6: new package
  support/testing: add python-pyside6 runtime test

 DEVELOPERS                                    |   4 +
 package/python-matplotlib/Config.in           |  18 +-
 .../python-matplotlib/python-matplotlib.mk    |   6 +
 package/qt6/Config.in                         |   2 +
 package/qt6/python-pyside6/Config.in          |  32 ++++
 .../qt6/python-pyside6/python-pyside6.hash    |   9 +
 package/qt6/python-pyside6/python-pyside6.mk  |  86 +++++++++
 package/qt6/python-shiboken6/Config.in        |  12 ++
 .../python-shiboken6/python-shiboken6.hash    |   9 +
 .../qt6/python-shiboken6/python-shiboken6.mk  |  57 ++++++
 .../tests/package/sample_python_matplotlib.py |  39 +++++
 .../tests/package/sample_python_pyside6.py    | 165 ++++++++++++++++++
 .../tests/package/test_python_matplotlib.py   |  48 +++++
 .../tests/package/test_python_pyside6.py      |  63 +++++++
 14 files changed, 545 insertions(+), 5 deletions(-)
 create mode 100644 package/qt6/python-pyside6/Config.in
 create mode 100644 package/qt6/python-pyside6/python-pyside6.hash
 create mode 100644 package/qt6/python-pyside6/python-pyside6.mk
 create mode 100644 package/qt6/python-shiboken6/Config.in
 create mode 100644 package/qt6/python-shiboken6/python-shiboken6.hash
 create mode 100644 package/qt6/python-shiboken6/python-shiboken6.mk
 create mode 100644 support/testing/tests/package/sample_python_matplotlib.py
 create mode 100644 support/testing/tests/package/sample_python_pyside6.py
 create mode 100644 support/testing/tests/package/test_python_matplotlib.py
 create mode 100644 support/testing/tests/package/test_python_pyside6.py

-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
