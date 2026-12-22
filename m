Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A65B606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EzLzL2HI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KpXR2hgh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4DB5960ACD;
	Tue, 22 Dec 2026 22:53:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 243auswIdcs4; Tue, 22 Dec 2026 22:53:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5FB3B60AEA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980022;
	b=HbPGI+JuFOvWzqd/Z9kslwDvUaflHK0RkLbRkUnXM70M0zSx8PzI7xWCKP9by4QjNm3e
	 brEFm2YTJ5p8fZbMYvEjmC7RLbSoRrxeR7kdWPP3bHEv37c7mEfSepMUX/ag8NohJaLbI
	 DbT1egdaIH6YeAs5KPzLCHk6SG4x96h6xVX5DDWG3B+K7JMCyAoYWWTY2ZIEPbFFJQprb
	 uwU2zb8bXma9QyE+xyTX/pJ2ityB2ZuGzk5J26tLINADsMtYqRE0Pevn5+LUs14c8nAPp
	 5AnUwTEXSJ0qDzGNIrnWUjrZ+CuGjSo2dFij/nXQmsUN+T3vDXIpLAzaDqaRDmNBtPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980022;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=hZwJ8Bu9xxB16+4Yr4/nDL1nPWJ1CRCPfTukJvkY4aw=;
	b=Er+cctdE6M+P0YwhGsGglcrqDQH/lF8bOzdCpkZZcb9pEz5JVNGhsy6TevCa91JRGPIV
	 DqRpZq1GCg+Q17GDj7r2w1XO1tB7bDWRcZjCfZuevILUtVUgf6hVl58gUOg1JnCH7wlCw
	 PtKWNwpOfAhN0DnJmVZYpqOTkO0AXx9WA59T1w1ycjbhFou42eQ4r2g57kBClpNQARHyA
	 15yiKZf5jgvnwgEVymtdeUErdZzH3nnOzEe0+oGqvq9QWKKVdS6Eq62XQXspW4Cm/5wKu
	 6OBzuVU5lZQpLgVaFkVEpHaeN72k7ZrLp42afYaXzcVN/7UwNH1GZHv7aY1rSsTctgg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980022;
	bh=hZwJ8Bu9xxB16+4Yr4/nDL1nPWJ1CRCPfTukJvkY4aw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EzLzL2HILgavXWRq9k0+v8zicdaVTeGvCB39ntv+xQbH8FznHOcnj9lWH9xuFPE6f
	 dG8lUgA1qVwhk+D0P3EEJj9mhVUvwOFajX078cB74+pygOxyNVWK5pRZR0POBzDK47
	 YYhXk+3+xAGkAA+KVHwQAtBkfd8yr7Qv3xZ5l2CYkifLx2+Abdig+w3aQ/tOveA5Ds
	 a0R/fNF8vixZRuVKytfaYisWqiHgA31RSvW2fWSixh01ybSL2rNSsbs2Jrmk0/8ALy
	 MxMvj1PxyqESJKq19QrZYq20F5VJau4sT4w0VdHAa4WLChAzz0xsqheRPUUB26SeZR
	 4E5vKQCb5Cwqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5FB3B60AEA;
	Tue, 22 Dec 2026 22:53:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DF1B352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F3ACA40201
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Z8CkSEVsH3C for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:53:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EA0014019A
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=KpXR2hgh
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EA0014019A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:38 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8jgxCnOa83fQg8jgxUOcB; Tue, 22 Dec 2026 23:53:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980016; bh=+hfCBR+sHNejgFRzVuRcTwqkigN5M5Feki4ldyqGcWE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=KpXR2hghDJflWeQVxsnByiLIK5kAtPr5SqXSFFmxc7w44ngy/pg1R7hpKI+m7HZH9
 hi2vwR0+fh5XhoG5oWaYb/S/Mr+CUVrwUy86IMfjIrC1WYtKG73+FnfmEJTDYzqBsY
 FrBs7CGEl4hHi6DB3MgwVOA0eng4EQYSQI6J6HynVf/xI7Wlxup1rVw2kZIJXuHB4M
 1lvLBp/vyxuuJAzhcY/2HwcPr2MP/91hdWDJVINRSapTwa6F2mCCD+T8zh0oANZfYi
 DHtmRF54EAiF8C/+JsvQpFw3VB1603KD6a2iZOxM+Uax0ZZik0i6EEhwr5Z+MTu5Up
 v99+j4xMSmuJQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Flaviu Nistor <flaviu.nistor@gmail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Tue, 22 Dec 2026 23:53:36 +0100
Message-ID: <20261222225336.1490657-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260218161503.125586-1-flaviu.nistor@gmail.com>
References: <20260218161503.125586-1-flaviu.nistor@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfF5O0aU5bg9wSBVZiMVQZ6Rauwreqoxvd2+l/wh438wLHH+AdlpfYZ486vsvTBpRqsOASaxaoCLdsNVTNAecDqTwNHwSlnxm0psO3sV6UuS7RKNlqsBd
 ZBbeyBxeKEuX1SYmgJrvf0BekiJz6uLmdB6bQgh5Zem3mVbV8vSt9stt+OkJ1AQ+2T4rbhJj62JZcBur/9oDRGZBkBz6c2aPxnVNKLZ77pAPC3AXBi2eekMK
 21pteMRVLy/XQNgdDitT/u9QTv+owH+lXfrjfHTVCRFYq9c+jujFdR2ToYK92FuabnyUicyZjJiFonHxFZqDLUJUZ9F8KtUerla3X2gWqao=
Subject: Re: [Buildroot] [PATCH 1/1] package/python-rich-click: new package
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Flaviu,

On 18/02/2026, Flaviu Nistor wrote:
> Signed-off-by: Flaviu Nistor <flaviu.nistor@gmail.com>

Build tested on top of current master (033496e3b6) with
bootlin-x86-64-glibc: it builds and the tarball hashes match. Some
remarks:

> +	bool "python-rick-click"

typo: python-rich-click

> +PYTHON_RICH_CLICK_SETUP_TYPE = poetry

rich-click 1.9.7 uses setuptools, from its pyproject.toml:

  [build-system]
  build-backend = "setuptools.build_meta"

so it should be "setuptools". It builds anyway because the build
backend is taken from pyproject.toml, but with poetry it pulls in
host-python-poetry-core for nothing.

> +	select BR2_PACKAGE_PYTHON_CLICK # runtime
> +	select BR2_PACKAGE_PYTHON_RICH # runtime

OK, that matches the requirements on PyPI (click>=8, rich>=12;
typing-extensions only for Python < 3.11).

Also, the commit log is empty, and a DEVELOPERS entry would be good.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
