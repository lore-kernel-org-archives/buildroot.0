Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6375606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gHgXkf0w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eB2ya3+d
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 44F3D40D5C;
	Sat, 19 Dec 2026 10:26:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iuhV-6_BXdA0; Sat, 19 Dec 2026 10:26:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5E07840CCA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797675982;
	b=o1cEFUDxv7chHFL5mEkE+pDhYHq6/5UZGcSuml8NaHTerF3vcYXMzxEUwYg3LzIfzDIo
	 IXdS4hb2Ntw+p+eSL1KvLS4rleJHsz08NUbMBlNU+GXlFxmdwVid9s9AinhLLFUQQ6L8t
	 dP9UqgiavknI4P/zqneO9Q7KfupPlnan5AXBROEc+KjtQNPKMgn4DNs+B3HdhmlrrfzIk
	 gFYqaKJuWwnEKF/9Qe/KGQJWH1wxXH2Wb792Ek37/0fGWrGZwVDuD4uWas/ONXnx2qxO2
	 CUgmncwTmgMZ1fi7mQ+3JLdwuiqNNEgvFbwwosthX5rKEkAYDJzh1m/YEZ3Dsz/DD5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797675982;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=G1u85pnwsni6VqbbnfRgoendksgB4zb3+h6+IFTF4Ek=;
	b=ILGwkL2qpHQDDagUgMGYQAFkKxOQDZS1rQ2XhxKJ8BSkI/0qwj2kczN+5Rs8gMwHijMN
	 8WJm3T8+PNI6+D0d3InLc+ZJDsujowDw/Qpa3qUergbGxfaEmdgKkzL4cln+zsJht6r9m
	 c7WFCsrAI99CKIOB4opTNUH8aP5z7AWnq5Fp8xagSnKbinWe3ZnYBsNIhoCZrzKX7O166
	 qPaWWj5Svc8UQgzPE83gWagpX1JXNN6CvxBVnlr+qAOnTHJ7quKK0Yj3vLIFyKFMwQjqb
	 Z8C1G53kxf7u/f/YPomzqIEtcg31MVZIxN4l9F/8bFcxTH/eQu0WYqRijFd3QotvvKg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eB2ya3+d;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797675982;
	bh=G1u85pnwsni6VqbbnfRgoendksgB4zb3+h6+IFTF4Ek=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gHgXkf0wq07DmIgj9RhXUz8bYam0+GLizug/Eri9oSISRoUjVxbYIk8Fv4iKa8sRY
	 Gf3GAZFTqIocoy/Qy1uzDFqZ7i7KpmBM76inG0FXz4L7NhGXLrl+V2EAe1KbKljJRa
	 lQeYOg5vPBuJ/VMURgBADNHV5tXT8zbeSuTG77cDGJ/mdjJs5AgbeVmd20sJ4nDhbc
	 nnbpaIV77xcUImwEbSQ3zCWVZN81K5Wp5KGelMc24HK2MnDNpYBbCRmGjK9cqKj7j0
	 n10/PGMfb3aM7q2CAV0vwB6yULkESqI+Of5WA2Cus5zDsxbqukveNdvrcNBUCLogP3
	 PWeOaUpXK3hPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E07840CCA;
	Sat, 19 Dec 2026 10:26:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id EDD9FE4E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D362040CCF
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ch4NtAJ0Msts for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:26:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D49AA40CBA
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=eB2ya3+d
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D49AA40CBA
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:17 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erdnxsezVW4WderdnxMrsd; Sat, 19 Dec 2026 11:26:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797675976; bh=7vF++zhcXut7cvb4C2Clt/CY5n9kyskhxSXP+FsDWN4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=eB2ya3+dghDV30qSdOGR/oS06pFq62e9Y82YEVx5b37hs/2qdbGIXwehdHhFsvg7u
 QTu2R9d5FUy9K7wW7hoxIF3+XXMn6zbB6GVnTFe1CD5yb31+qOQUrOX/jjr9JQVdKU
 ZUguzPvnlSLNEX6fLxVyBSk8Ws6DS9T8q9N3KG/cxLKyMgJiiNYhzsslqRPWrHHI13
 UOOLyUYQCgweqzRuLyIJyZKf1a7MGibiKXCngzq+2n276i/J3ju0W4YilUTbpWe+xn
 e2OoYZ1WS3p7OqJB3FcMW6VfwoEBxtG9ezQvo+siIk2ZtgKmmvzMU++of6aJMeMvII
 qZhsYT9LQEU0g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Sat, 19 Dec 2026 11:26:15 +0100
Message-ID: <20261219102615.365366-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260303171931.1065151-1-chakrabortyshubham66@gmail.com>
References: <20260303171931.1065151-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfC3ofrD8iK5iV/3ZOp21zg8fk6Xc41PPJEQXLkwEZ9V2ZR3wTZsB2MNQurKYtxSwr30kHtotDnRoK4ih6DOGydR6dackRzma5vrJYd9yNGDXaz+35SCB
 94BjryPxYM75eAEonVLLhxm48gfhmSohQDsZErURcckRwZV6DPbfs0coLdXOnUkYAJDV4VL47D7Tb5r3WL7hkXNBM3Uu/gIurqDaMFQEamO0erlV2KApPnOx
 slEGQwD7JJggduv/8t5MofvHwPuBCsw3XBQNDSclglhsjcwsaGEP/shrjK4x0eZ9eTLRimWCLLlAKeikdVjzFA==
Subject: Re: [Buildroot] [PATCH] package/libenca: fix getopt declaration for
 musl static builds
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

On 03/03/2026, Shubham Chakraborty wrote:
> libenca ships its own getopt.h with an incomplete prototype:
>   extern int getopt ();
> This conflicts with musl's unistd.h which declares the full prototype.
> Fix by providing the correct declaration.

this has been superseded by your own c70315608a ("package/libenca: fix
C23 compatibility for getenv/getopt prototypes") and ce1394ee0e (bump
to 1.22), both already in master. The patch there fixes the very same
two "extern int getopt ();" lines (plus getopt_long/getenv) and has
been sent upstream.

On top of current master (7f6f6680ee) this patch makes libenca fail at
the patch step, since both patches touch the same lines:

  Applying 0001-fix-getopt-declaration-musl-statically-building.patch using patch:
  patching file src/getopt.h

  Applying 0001-src-fix-C23-compatibility-for-getenv-getopt-prototyp.patch using patch:
  patching file src/getopt.h
  Hunk #1 FAILED at 144.
  Hunk #2 FAILED at 161.
  2 out of 2 hunks FAILED -- saving rejects to file src/getopt.h.rej

For the record, check-package also complains about this version:

  package/libenca/0001-fix-getopt-declaration-musl-statically-building.patch:0: missing Signed-off-by in the header
  package/libenca/0001-fix-getopt-declaration-musl-statically-building.patch:0: missing Upstream in the header

Can you please mark it as Superseded in patchwork?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
