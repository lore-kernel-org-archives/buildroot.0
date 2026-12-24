Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE009606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YtPl0OfI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gbKgQc6Y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA24240A22;
	Thu, 24 Dec 2026 14:05:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gLwAQRRr1cM4; Thu, 24 Dec 2026 14:05:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BE45640B45
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121102;
	b=bT753KpwvHEJzwwM/1iA4IQmBSYgpMyXM1uwmmMgKvhMMpKUg+LnRTe7Ln4Ez3IBWfpq
	 FRiCFFOm0ynDfvcwBXfPavOh5CrZ+C85LW+aTDuIvYu0kBCLs0Td+dm5LXkhwj4/vh+0i
	 Pa1L+3miEimtiTvLYS1NSjBwxuvDAWV6vV7/2R9GRP05SClFVsArl9N9TdeSM7FmuL/Mt
	 k5VWGuhbN+RFq/xxoqJMbwqSt+KoDA0ZnIb6z1er2HDVETjxSadpHp+Hn8dUIGRTQtwNI
	 zF55kZycbN/bXA/mgedejmTXwOGwbx9cY+2QMqZCrogfsxQG6Qk8dTJDk+kvZ0oAEQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121102;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=cdwytFeqHHcGFpZFEkUMnTC5ioJz+E/E//y3Lts4zmQ=;
	b=j4KoX7Y8pKB4nlodtIERuESeLkvfaSxlxnYXwziFHjV1Me+jA0E20hJbW5ye11fBcB46
	 jcjfaeE3cx4TDBRFtB34bwh7gy+BPEBXH6CIgpX0YgjdsXE5oa02avZ9KSee9VvuWiafL
	 gn18ZqLPxRwHI1zdPnUR6v94bs3TABOoe1i1OBqx3kb6zdaIovhs/qe38pomftuy9xPnd
	 xnq3faHW6xU0q5VxswHtWJEz2pFO/15wOI9kgGsqCnom8K6VdJdAJxii3+FQkP5/iiFj+
	 IAqI6dZA4T3/w0kL3RoY61JbOsDEmuaHqaIadQ36pZqgSNT8vnDLChz7/pnytnELtwA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121102;
	bh=cdwytFeqHHcGFpZFEkUMnTC5ioJz+E/E//y3Lts4zmQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YtPl0OfI3DXM/KCAaHeLCCHiJzvqt4IagpcY/M5SFV52QuSeybUuvqOUFTWBC66Xz
	 LtdmNgCI3sLxhN2nS3bUIFYLTFhItgMZ+qtAnC1hX4qdvbd4GyRL0A4QYRA3+jrgCj
	 zGVTi47zB5802/FzUoFYD9QyI0l62ygnv3dR5QHKH5He9lifucgibtviW+QIufjGNh
	 VQpckA+AKRKEaTmqwAHPuijytmNka2diIjhlGUkKETq6j179mIXWOWjCN3VsCum3y6
	 iMAbfrigCoEsRw34u+vfNNvmXnILogp49rH/8ZxYpwzDqYEABFT0g7lexzRrG8a+7R
	 +V+pjRJdSANiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE45640B45;
	Thu, 24 Dec 2026 14:05:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 58D4F75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4A2A66084A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7KFeNDiioAuR for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:04:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5A324606E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gbKgQc6Y
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5A324606E5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:56 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjR9xOpJQiOfWgjR9xA8rp; Thu, 24 Dec 2026 15:04:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121096; bh=rOdajUylti777Y8HZrm8wRg/b64ypWtG4DbKx5MMLgU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=gbKgQc6Y9ZnHCGrU2P/H2oundkFFYVE1IDwvWvmMlzYjhJfqY2z3CW5t/ftntwrWJ
 kPQLmwy9Z00my3OYO3O4GHsmgCE8uce93tr8eeCMYRnabQikS4s+lbWUIOJ5wqAn+q
 Cz6Z1kwqIsa/5qA/cjcxYGhaFJNFrP/mcTrC95ojhZBr9nfiWFRdzr31J5JH85b+BT
 HreTgvgyv7bbhhTZpiVfRccWeJmlUfilZ2ER9OubTSxpI26v+BE3NH1I+15AmrU1Ph
 kMhIJq//vblp2AxTWlBmJcSczSYrY5dVvhHh+UHPPaVjoEme5zHNTWPdG+Y2ThaKJ1
 Rr1qzitwBvO4Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261024191920.2149450-2-james.hilliard1@gmail.com>
References: <20261024191920.2149450-1-james.hilliard1@gmail.com>
 <20261024191920.2149450-2-james.hilliard1@gmail.com>
Message-ID: <179812109597.3799525.13262256238725198842@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:04:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJrBeG6XeDhYqkigrjWMYksUfLasjl9+OUCLNn0Gbh88lNjLoQXaF4326oPgqa+9Kdf0TJtBkaSPzGFcWZdVnYgnQqCc9v1U9YnIajdDusKU18XX70Za
 OyEB/pm8ghlpUpWI+DlE/aGO+T2Gog5A3ONcex0nQZyJ7qdQjCWOrw86TPAE4S7BH1BswrXvGUkXsyehwpeB0UDf4NIyduZayhI//Z+kIcTbugPqBG2PU0fM
 LKjYL/raBNAaHJ5X3ZXiTBOasH3m28tsjDe4RUCgCDQ=
Subject: Re: [Buildroot] [PATCH 2/3] package/python-ast-serialize: new
 package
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

> +PYTHON_AST_SERIALIZE_LICENSE_FILES = \
> +	LICENSE \
> +	crates/LICENSE \
> +	crates/ruff_annotate_snippets/LICENSE-MIT

I ran python-ast-serialize-legal-info on x86-64 glibc. The vendored
0.13.1 tarball matched the submitted hash and all three license checks
passed. The top-level LICENSE also points to crates/LICENSE for the
bundled Ruff code. I built the host variant and called
ast_serialize.parse() under host Python. A valid assignment produced
serialized data and an incomplete function definition produced a parse
error. I did not run the target module.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
