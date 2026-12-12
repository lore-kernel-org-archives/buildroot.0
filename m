Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AABE606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PFDzd25b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ahUc1YO1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 68A5F40C70;
	Sat, 12 Dec 2026 15:32:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q13GOt2jS7jC; Sat, 12 Dec 2026 15:32:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ACD6140C24
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797089561;
	b=HSUTrf71eBmEqAlq9Rdixbj3gIDHqJhK1uJxBKypoFNxkestJzwhBvKyX+h+Fs5K5kKY
	 AVLh2PpcvV1vcT9l1M64bh38qlHWZMXK2tORbicSd/RgiO/FAeo54f4/SCfflbPV0panM
	 rslUHuod9rjrgHoQZrDYiC+U7djRQEyKbs5CPjrXQrGDLD79q+4uWsi+mHDqBgpj3svIM
	 cgrKp2/EMa1VYdgNSyKmvFB20pKpskKwy0l7hNRjjwxsuStwxZ9BOSvhauxe4ARugqFRc
	 US7PDTV2Yk77wv37xnu32d97H7vBuqoUDn1BWoUGv2jKbLw5TR7U6rnymaWOk3IWltg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797089561;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=0EPMdYuWyablCbigsGoXTsCaCCfYQj/EkxsJzG12Z38=;
	b=cc1TaKI4sf/U0mz3gFZJbD+/tSfQMx8g+qzNMYzLDuEZKkKYREG6uORQnenZt2RGbf0U
	 p++R+sU2RkbcYHyPEnLUZTqdu9eGZWr9R26e0QFh7eU9TTBl1rYY8iy2f+3n3/P4sfSxP
	 IX3js/Vfu3ZG4daSO+WDZqVvlV2+d5lSqx7bKi+VhA/gDr+h7GCjMyxSr6DNTC39vv4tk
	 DH1BzZmFRTs5hOhOsDBHf/pGhiYhwW+8zyH+zRRI3Yk2pAv03d9nd8yuRTSez4b94S7R4
	 Lz7IJyd0i88ra75k0swLrtITHKHRup7PJeeEV8t6hBv1CEX9lPa5QAuEddjcb9j0iyg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797089561;
	bh=0EPMdYuWyablCbigsGoXTsCaCCfYQj/EkxsJzG12Z38=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PFDzd25bsAxO3gsC+9CoO43mZhwBb6ZmBAz1T6yisG7GjpvDnyAgf0Q3g/fFQZa4z
	 WiKMVELuAN5pVllxGFJXl8ZR98jCl/m2nQcPHm51DALmWh2+yMu8PFIpXQF1krtuPQ
	 0HR6s/Fyh3heB1UOzX+1GsmPhWkuBh8RQaOQJgUYn8VvoXYAUSBqM+d0/FCtki+27U
	 0LmRTSAhnIAGEWUE3OTUHNb4L+zC2PzOY6AT9opPZwFMMUFryApTYCtvCtMckUlL/U
	 lxZvt5P5BiU2pyi8HahAvQYMwH71ToQGwdKN9GsCcbfsLD6ZubgyQnS8GBOQ9XPZTq
	 k3/Z21PkQ9SOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ACD6140C24;
	Sat, 12 Dec 2026 15:32:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 04C0A325
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EADAA400CE
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kXhzbJGqwHbc for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:32:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 409F4400C2
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.164
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.164;
 helo=smtpdh20-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ahUc1YO1
Received: from smtpdh20-1.aruba.it (smtpdh20-1.aruba.it [62.149.155.164])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 409F4400C2
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:32:35 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cP5NxoRmqPJBKcP5Nxbn6d; Sat, 12 Dec 2026 16:32:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797089553; bh=J0ThXzsNSPP4b8ABFbu80lIjt5p5IgqYPaMjhRGwfM8=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=ahUc1YO1Jsp/lfSnt+XRvaWl0karucV0ecvHIOBfJiPZlDlCK3aCbMLIIZZauWCo3
 E/0WeEG7f/qQ2Zlj4KOwsaaWOyRZnB59pn3XeOPWCbz7ww2P4lj+oQd8nAOFaWd4uT
 DcLahDxTMlVqv0O2MvtslptkNlb+O0oyffG5ZOIL7fSXNbCYaXKIWUi7OlnusO9/mW
 xkNMXGa6PG7YAda/g9NhMk8xyNFaH5hgPo0rQWPUYfMt5nn7TKdwoR0gblZTrRMPPt
 s1uhDJMTUdMwvQNhH1w9gvGrhtePQaTfVIXW36CACEvxb/cJQVrTy7lxvwuYeRkkKS
 TUYI4xh3c3lbg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: =?UTF-8?q?Ga=C3=ABl=20PORTAY?= <gael.portay+rtone@gmail.com>
Cc: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 16:32:31 +0100
Message-ID: <20261212153233.1591455-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250124092554.1547973-1-gael.portay+rtone@gmail.com>
References: <20250124092554.1547973-1-gael.portay+rtone@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHeG+qM9nkM4Gt8mvr/93M5zlK2jDj7rm36tpYkOzPEmyDuyspCBxyQIRuBICpKhfuHRbCNxlytKX+EQrDo4CsqdSI4i5IAcCtH6YhuKWfc+Qx/lft7O
 cRHJLwciSSHLzNJ1olpomB7VnnKjlODqGTQn6fNlF/REUsxQj5DGmXXhqsOlShhtt2Uct0hU29yU16DJkfbaLHBNKUy3pQJSAZpoNAuCyvdDE9j7VR7sqibQ
 h2pO3mqZWU92SgJf/rs/SSSLmo4eTd9eSHXDUy8ybRA=
Subject: Re: [Buildroot] [PATCH 1/2] package/openssh: list sshd-session
 server programs in help
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgR2HDq2wsCgpPbiAyNC8wMS8yNSAxMDoyNSwgR2HDq2wgUE9SVEFZIHdyb3RlOgo+IC0JICBT
ZXJ2ZXIgcHJvZ3JhbXM6IHNzaGQsIHNmdHAtc2VydmVyCj4gKwkgIFNlcnZlciBwcm9ncmFtczog
c3NoZCwgc3NoZC1zZXNzaW9uLCBzZnRwLXNlcnZlcgoKU2luY2UgMTAuMCwgQlIyX1BBQ0tBR0Vf
T1BFTlNTSF9TRVJWRVIgYWxzbyBpbnN0YWxscyBzc2hkLWF1dGggKHNlZQpPUEVOU1NIX0lOU1RB
TExfU0VSVkVSX1BST0dSQU1TKSwgc28gcGxlYXNlIGxpc3QgaXQgdG9vLiBUaGUgcGF0Y2gKYWxz
byBubyBsb25nZXIgYXBwbGllcyB3aXRoIGEgcGxhaW4gZ2l0IGFtLCBiZWNhdXNlIGNvbW1pdCA5
MTM1MTJlMzAyCm1vdmVkIHRoZSBsaWJ4Y3J5cHQgc2VsZWN0IG91dCBvZiB0aGlzIG9wdGlvbiBh
bmQgY2hhbmdlZCB0aGUgY29udGV4dC4KSXQgZG9lcyBhcHBseSB3aXRoICJnaXQgYW0gLTMiLCBz
byB0aGUgcmViYXNlIGlzIHRyaXZpYWwuCgpXaXRoIHRoYXQ6ClJldmlld2VkLWJ5OiBHaXVsaW8g
QmVuZXR0aSA8Z2l1bGlvLmJlbmV0dGlAYmVuZXR0aWVuZ2luZWVyaW5nLmNvbT4KCkJlc3QgcmVn
YXJkcywKR2l1bGlvCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6
Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
