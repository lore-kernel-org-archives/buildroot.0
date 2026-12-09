Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A33606A330
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 10:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EDEaBi0Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gd6iubXy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 30C07802F0;
	Wed,  9 Dec 2026 10:57:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7pQ4Bww9UaVe; Wed,  9 Dec 2026 10:57:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A9D5B80C27
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796813838;
	b=Wf7rIchIbD+oyrTzDhrbhff2cNZYG5R07g6DmyUudyXtAO8gISBEJqhooGw/Wl+B0L62
	 DOBu0vvLZCDktUdHxJ1JXqZQqxVKt1xUX8wmGpptHQ9kNKY3C4PeRo92NjvnckmxPmHHJ
	 g60dkPel9XS92EP8n3rCN+Md2ndSGVR2j4n4Q5Wb2kh37gUDjj0xrsyjzwT3oRANYDBXK
	 htpRmeQ77REagya+sQSUg4G34V5/M9sxyqZo6oASuRkc6CONpseWbhS8XFoHO8TBEZNY5
	 mhE679rOM7UIWLWVKvGAZFrmOh+c0F7dNH5tsNckW9WfO6sHnvcb7wZ/wUYuDh2GKOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796813838;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=wswQJCFGxXa49bH6DkUMbQldjdFvGKfmvrh9L4zw+SA=;
	b=XUksX8v8Qf+1EO06EoVM+gX1XkPXjeHyXILfsO1PdkDG7CHGgOwYtVgFuCHUMKpzNztv
	 gUJlSD7m/aPPT4QNugMi55PzDnM7tlFp1W7QdGX65L6+4F5K3eEt8OEy4nUZScQApehDg
	 bFoSh1RTxfMjemyD21C3t08tJMSMZdBYmN6TlVtQ2sOD25IHXBdljX+O4nDr/kD7cyn07
	 3/7H8fB6gypG57gTY0+mfBkNoWz/YwhayIVBAbiUWrxcY8K4O7PoXFiblHmTv7tReSVNh
	 huDcf32gstxCZc2lbzNHcxdSD7KWtXLkO++re+5G5MC8I3MeT/KIKDzmsZ/D5qgVEFw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796813838;
	bh=wswQJCFGxXa49bH6DkUMbQldjdFvGKfmvrh9L4zw+SA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=EDEaBi0YyErq34wDPJ+BM0VWjLoTf8dXg46dgTokkNDLrC9lCdg3vkec8GR5Beu4B
	 SwHN/o1gRj7L/3eY59HQq9vOnagELW512IJj3HC2Ou5CGtP65xWjmnRGElcwThX/gE
	 nQNJZSwEfrr2O7vXLFD9lJu/na13VAVEIxpU7/velmUmW/7kcn4Uu3FyfKuH5czCfb
	 fe/N4LYsUSufHQW5UYuZfxPEKNa8S9sv/ngvA/ioeYH4+WGe/gSt6o4KfFZEeC4XCM
	 r2cpi68uq3dqUpZBE1I7QLw2vI9a9nzsAW4LRr0UU2BY6Rs359a6Y37EV8ZVw+bbda
	 N1unuprmzVI1A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A9D5B80C27;
	Wed,  9 Dec 2026 10:57:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A63B31C6
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:57:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 860D1400E2
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:57:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K-dYbh0yjyud for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 10:57:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7D99140076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=gd6iubXy
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7D99140076
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:57:16 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bc0b273d2dso5079445e9.3
 for <buildroot@buildroot.org>; Wed, 09 Dec 2026 02:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796813834; x=1797418634; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=72GwiCu8lk/1U2iDG6a3tGf4oNUki9koqgPbpU4/g60=;
 b=gd6iubXycU3CrFbumJXghyx9onUbn9TptoU73jWFEol89g9Ok2USQvaBHhfYeqw7pf
 I+fDtk9EN3UlhwILEWG1ZOgmomSjRyrjn/rY9zHG7bJ/vYAZ58JEJerKlCRiy3GL9nsV
 FY1ehL6rf4Z0l+V9xy7S9YBYj4gcyIYeu4UUHxW8IRKv/VtnCNqWFLwGu8WJYPlEbfq2
 ulXGFIdrXsaOxm1Fx0SZXjjwxWwpndZfFQfe3u7zjs0PT2irt5sIpaFPB4R0Vl6Qdcq+
 AABc/Q33d+vLq+j4/14Y3B7V7X3OzcabtQwtP6Mt3cJOrRXjWyddS3XsbRWc0bYQJuc1
 Cdmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796813834; x=1797418634;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=72GwiCu8lk/1U2iDG6a3tGf4oNUki9koqgPbpU4/g60=;
 b=o3LrYFspoAZ8HqMyo9ETSPR5RklUCpfBNhdLr6UHPQNDccVN1gt+3Ep6eV9b6qYED7
 YZCjHM/tf0N29KFba7oBfA5JQkmKhJZWegCz30cjBKoSNA3f+Vx3bvZfZGvI0zHQk7gP
 Wc1/3lgruZjg10vy17PhLi6Duv3A3mJ4yPQsaioScQFek0PVHPVc8CyMqpluH6ovyBZ9
 w5qnTcCTxID3o9p/fpJMqJEdo3fzoy/7PS8FL4d8gVmenbkdIzxM9miU3LLB8q/wZVQM
 M+hrQqhHzGF0a1O19A4xh9UFQaGrfqwbrPsmCDHZHv1AUL7RFKVHc1s57CQPoCAJoxAP
 NzOw==
X-Gm-Message-State: APuU4Z/TxzjANstPVYuWmOw1q+W81XsnFzMVyeJ4amLo8a5pzzyWrNr6
 2SNO0zvvztRNt5eIyD9nLCqswZBJ56uBV7fLrkCLSJUkX/w8rkNCI9jFrOJoKHBe8RA=
X-Gm-Gg: AZFdTZfcwHdPkoq6eN+oz0pCv9VO9DiFUaJvoT4ZJemahTxxeUY4MvelDjTFp9f5Ro/
 SmWFM1m0rs8nbas7X+9Cym32yC+pYjVrAShoWeNad3g15Y9XQAtnmg01zSe55Fb6801GooMywij
 QsioUH8zskXImySUGhOns78k9YMIcPAJtsqBG3iBvedH50wlSpf8Yxw2LQSVLBC59qK+j09fsre
 kBAqWkFyLnvYPHmWEinmN9dxmZI+9VMi0AEyUQ9dljDd+e0C34l8nrY6wSBNU6heq6+4dUJIRKU
 4fb3fpLErvcAbj8a07P1ZDysM9uGX2vFudRcg5B1lmpj9LZQGAVsHjkJ0ZM6fmUVNoNoqI7tF9h
 fTuIylM954ePzO+kxn8yuuChBu58RWsz6QsYoCD47IIOYyH3lITc7J9wdt1hmoFFBkz+lxTd9vw
 7kaz5H4wtHPnLpWqrOatCi4MlijqgVRHsbixp+WL70VeTFHWnZemLiYCBRbntNVIT9GJWSJK8om
 Oby/6vh8TXNrhjfLprspzcVxNYbHy0zUDqTGZ8th+tTz0QcoUaEO0eQyGCB0A3dgtBlEzpQV6A8
 tmg0VcMaS2TlwEEXS9wsnsD2JZNhKHubav5B/6Oain4bM2l9n+I=
X-Received: by 2002:a05:600c:3e83:b0:4bb:5f07:10d7 with SMTP id
 5b1f17b1804b1-4bc0ed594f6mr47616215e9.26.1796813834202; 
 Wed, 09 Dec 2026 02:57:14 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0f2468cfsm42066875e9.5.2026.12.09.02.57.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 02:57:13 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 11:57:06 +0100
Message-ID: <20261209105712.154171-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261116213612.873856-1-angelo.compagnucci@gmail.com>
References: <20261116213612.873856-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v6 0/5] package/python-pyside6: new package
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This series adds PySide6, the Python bindings of Qt6, and Shiboken6,
the generator that builds them. It also lets the Qt display of
python-matplotlib use PySide6 with Qt6.

It updates "added package/python-{shiboken6, pyside6}: new packages"
by Dylan Bespalko (v3, August 2024). Dylan is still the author of the
first three patches.

Changes v5 -> v6:
- Bump to 6.12.1, to follow the Qt6 bump now in master. Qt for Python
  must have the same version as Qt6.
- Only the two .hash files change for the bump. The license files are
  unchanged.
- python-pyside6: fix the license string.
- python-matplotlib: shorter title.
- Rebased on master.

The runtime tests TestPythonPy3PySide6 and TestPythonPy3MatplotlibQt6
pass.

Angelo Compagnucci (2):
  package/python-matplotlib: support Qt6 display
  support/testing: add python-matplotlib runtime test

Dylan Bespalko (3):
  package/python-shiboken6: new package
  package/python-pyside6: new package
  support/testing: add python-pyside6 runtime test

 DEVELOPERS                                    |   4 +
 package/python-matplotlib/Config.in           |  15 +-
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
 14 files changed, 543 insertions(+), 4 deletions(-)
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
