Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A471606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LTeQlwcM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Y9cZgk7u
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E9A4B80F4F;
	Tue, 22 Dec 2026 18:55:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Eh08t22VYt6v; Tue, 22 Dec 2026 18:55:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 38BD780F28
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965722;
	b=AecBHAE8Sj6pz9U9wV7vup4aRY3FP26/DTj6r6JV9r6GH0P0k6rZDQGCMgcuKmrOvGt1
	 WbLRftoeXgLYK9Gu34feZBkeFeQSWjEqc8wls3Sxr/AnC5jWoi1P8iN/bk4ClwyrVA3KI
	 Gw5A9YD16xV8JNYm95YX6sb/woM8ynTiOD/9/CMl263kiMXNI+vwdkpNV9O23F0+w5lRu
	 L0sV0SUFGVEpfPuC/gBvOnCY/Z0RFGdjLKxftZGs3x0Yu/qC/vUCPfAq2LTIMxwQyD1xS
	 vbxIVU8NKOh2Puo5AYbwvzg/qc74/EhfBP9N4LM2QbxmdaQ+TEGqY8WD/prEB+axKbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965722;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=i5sBRaMWQgeQxTM8nBIi/00Eaj87/zdPHg1ODdji9+Q=;
	b=AT8zRaSKlkgQ9rtI135V4jkuUKXZab3QUbqeSXQG++WW8LbeRU1k5VOgF2x1O4LI25/R
	 pKywgcvchqQgfkHk/C7lZerHHqS8AXvVJ+IDvmoFTvFzBbluJm7tUkR75JJ0a6WprIo+d
	 akBzTG5U8dUtNHnOJMI4qhPwSG0lgtZetiuFxo5E8Lwrk/skhb+Rxkq1UekCCW/rTmHqc
	 ArGa7+IBsg39+Ko12pzgExMO67FDRdo8lGwYGMinSW5DK46uVbueqipyk1mXO9Qf7YqJ+
	 Ms5Rbj/qSzcEnIfMpIpPjgP2uojlWdphgZDfJiHJbo1duhy3z8VT6eD2CRb1Qd1zleQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965722;
	bh=i5sBRaMWQgeQxTM8nBIi/00Eaj87/zdPHg1ODdji9+Q=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LTeQlwcMdNSzsbCqvuvt6M/1N64LxCxXoMzH6W0dr2+5eWorOau3iQiT+8nvJnX+K
	 igh6SB6QIRwc1mkBkZ3H3hnycOGLxl0zqUhXuUJfh0gltNwXVhShd8HqebxnM+njip
	 2qNIZQPb9YOxs39gh39ldxnXPLuR7Vcr2NEu1PJIwLUOwXmtVFEZ8EJewvxYaXm/zR
	 jc/RJZRDZi0YYsTJArQPmynlymLvtTMfm3G1nDO7nuSB9Yq4dgR5EtobkumhXmvnFa
	 uIVS1FTDvGRHMZDJUXCiiYI6THpEHCvI+osCaGweo0MYf8Hsb02kFphZChvCiS/0EG
	 fCOB/AQa3xZRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 38BD780F28;
	Tue, 22 Dec 2026 18:55:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 637C8352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:55:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5520260B08
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:55:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sgum_y5AKtlM for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:55:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0A9B660ACE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Y9cZgk7u
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0A9B660ACE
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:55:17 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g513xAewV83fQg513xTat1; Tue, 22 Dec 2026 19:55:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965717; bh=C/xr3QcmRDZHIieQH2JowZaPdV4UUBR3qkmG8R4kLXw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Y9cZgk7uhs+WfpNV1GzfuBbuPDrA5nL5dXRj4l3dY3byIhGl7j50vmZkRx0syKyGP
 vZIMbGbbdjJ9EqM1AQAx5xuL5tfYdRK8boRP81LpoJs1AZG1PzhK9uF9knvdUYwAHU
 ikFrL84T6BBhKZpHTXHpLv1+mfGmfqoGb/5MLcDTBGhvrnUscSLfQX7W3zYlEdoVet
 dhrrx2hhDD6XyAPdqERCjcqa+jHYOeN2pSLUgb/Wao2Mk2v74b0V59oa40N4tN9PvF
 VKFnz/YCq1ZPLr4+wuueoVxL0INCbaLuI/uP8d2XRiCSLtz11M+jz3gb4hsbUAkYab
 Otf3m+sOJdE3Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: chakrabortyshubham66@gmail.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:55:17 +0100
Message-ID: <179796563186.3605261.8856534682822645567@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260412190039.117660-1-chakrabortyshubham66@gmail.com>
References: <20260412190039.117660-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGRxNl9e+3HhzJ/JpCVkw0Hn+nw94QwxBCsAwXVKAsQ9J0iByep+yoTza+cceI8ZeS+/zmOC6yNmU8ls0hJ6dsG6ot/rkbVt1TQFvOMvS/fGWe3hnx1N
 cbyAxZLWKmStdzusq7X0MwkzoxnNnKbOC2LefmhK/M+hAOsEf7XS90BPRkLP6mDzwQPuzG7RZiUXkDHxeU5Od0cOsYk9vO6X7Zg1vUwdU13Zt+jcFEEm0iOD
 pEMhkC/g7mHRYFEfTGthSguC01E3aI5rzBxmiFzvDAI=
Subject: Re: [Buildroot] [PATCH] package/binwalk: new package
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

> +sha256  1e1b610b41d88e54e2908311aa85db98a9f19ad5f8f9dacd78e66e62dd706b8e  binwalk-3.1.0-cargo4.tar.gz

make binwalk-source on master completed vendoring and then stopped with
"ERROR: No hash found for binwalk-3.1.0-cargo6.tar.gz". Please
regenerate the hash for the current archive format and check both host
and target source targets.

> +	select BR2_PACKAGE_HOST_PKGCONF

Please drop this select. The make dependencies already pull in
host-pkgconf for both builds.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
