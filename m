Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809D9606A681
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kVJG6uLJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ldtOINwF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A2C6040B2C;
	Wed, 23 Dec 2026 08:54:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id taVtwxLF6Jvy; Wed, 23 Dec 2026 08:54:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7A59E40B02
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016047;
	b=jngUa3HkfV6lDFTJhoUjv8oVgkXiWol+lEdTkHKSQlQ1qWDXdqgu3y4o0IWBaRk1dWrj
	 n/nhX4/+rDYqtBVW80s0PQqYRlIV8afQWERpTQna/VTg7EJ4Yqm/WtdC8afQY660u5zvE
	 irYwH8dlVGqneucChuK3WM7olByLsiEFklF/5WCzULths3QivrHIwszgQNRhVL1TGXG0m
	 4vpeInF2lwUcgOfrMATZ1OXCWA/694vnKyRfXlYT+PGNdR3I3HVEnDcHMGz2a0s+l5RI1
	 ppdLSROz5CxRklh5v/zxZ6EdEmRstVYODWF/qml+SQdGWWE3OULysO/9isT8rdpKjeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016047;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=N2GdKA08iZwYJqCguAWAg5HwA4WDytLP5aDirw9nul4=;
	b=cueyH1/ymIio6BMel+OmHd4AnMH1VZYEjk6O5wjo81kcSclQkEvkhPWsZHJYll7nQAhl
	 O2krIFPxv3foGtE5rUmBmA/JxNXuTur63raUS0ea3sZw9NBmAeoBXska9Tyy2x/YX5LQa
	 1cK2f+DGqXicvRh65BUKRl8a1K+84tSTrQJg+ox9AX5BdzfmR/3O0o2/+0aEbRUIgEy0q
	 RVWMRmttxD9TdL76ElcyFjC9wmDMcQ/AlnjugJdw8InvJ+7wgMImOfYreJC9BLJef/L8k
	 F20V7fcnZmguY5ovuGjJ9+xcYF6cl1h4rRAcsdpoDolBa/Pj1YhRZM4LLiLT3P/GI/w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016047;
	bh=N2GdKA08iZwYJqCguAWAg5HwA4WDytLP5aDirw9nul4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kVJG6uLJW+e1rvIkDBI/ACKAnST75O/BKcZ8WLYCqMA78wgnfY7r8pKrw4Q7hv2YU
	 /i7tuausR27DX8/H17Tb/nx85ilgvF3EMnJmIwTy+e3u6GqrYm7XJGSOT0qwSJJcTC
	 eJBc8y7s6MAvt9UrJ0eYQkAaw69C6uWvgA0+1bmX9bbhJ6b0ev9Pg8xmJ1vFowuIQV
	 Vq5ukwlhrUxsC7W89Z3nAJtdY2nSOqQxRLXK3oZkMGm42yBTjglHMMoHaqPFEMJDVK
	 XkfrAzycV8d8Ym2OtnD7mrr8TmS6g6F7LFmow6KNpwp+IXB6jjUkGYw8CeTYHdylm7
	 rjV4sqZCNbjQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A59E40B02;
	Wed, 23 Dec 2026 08:54:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E9573FF
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5CF3B60A86
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V2Ij64d9NdPS for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:54:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0B6116070D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ldtOINwF
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0B6116070D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:53:58 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI6ex4Vj76VShgI6exh7WK; Wed, 23 Dec 2026 09:53:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016036; bh=yWAB5+O7PMl+tjWtkrKlnCOlXMJZtZ4chfZihZuDPBo=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ldtOINwFp/j+7XTAgEKuYALi9VXcVMfs9hfyCrg1qzPvV1/2ekiVPAZtoKngTwTrE
 MEDlEwduBnctmtEyHoH6M9ZEpkoaTlYSOPJfJl+xi0fT00E3CUYeSK6tiJHTH05jOp
 SFd0BwJtrbSEAH6KWHMaE5FaDjHfJ5094cnIFivVo2W5COcdUv6tPNA3hxlRiaHn2i
 xykEpoyvAUi5gJDVxco6aCcQ5khiZ5kCHfS7mROhPwgWRfJ+X0iC3bEY5eSqamEu+u
 p4QphlIB99i8J+Y6/YRd0JmIzLe9m57jKe5vzbdEc45b0s6ZbTSmJoQR1JHmcVWNdo
 NUFm3RnNsHlag==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: frcomdev@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:53:56 +0100
Message-ID: <179801602104.3730859.7186869712947145352@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260428171903.2621-1-frcomdev@gmail.com>
References: <20260428171903.2621-1-frcomdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGjCg2D97iNNV28Ry9IAteB9abE/p0OT+UY7AsIh3ELZi3vhqqgLgfpkc5DvsUB1lNQ4281YYtLgeoOe1Y/aAiEp6RuZQZEfFaIEZFWo6qhGUvHGmxQl
 /l557x8zeG4s+dQXopj+mcKuxZJj7QJwxfDx3y6JGNQ+S5YofHvUCpFz7Axmt8r78SX1U0cawfb0ZTGZrovMBb2Uw3Hd2hrf4vs99FM64WPQueIUWantRCOg
 lg4/8XZKdUnyyxgwBNJuRA==
Subject: Re: [Buildroot] [PATCH 04/13] package/python-hpfeeds: new package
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

Hi Alexandre,

> +PYTHON_HPFEEDS_LICENSE = MIT
> +PYTHON_HPFEEDS_LICENSE_FILES = LICENSE

I verified the hash of LICENSE in hpfeeds 3.1.0. The file contains the
GNU GPL version 3 and setup.py declares GPL. Could you check the source
headers for the precise GPL variant and correct this MIT declaration?

> +config BR2_PACKAGE_PYTHON_HPFEEDS
> +	bool "python-hpfeeds"
> +	help
> +	  Python client library for the hpfeeds lightweight publish-subscribe protocol.

Please rebase the package/Config.in hunk, wrap the help text and add the
missing final newlines flagged by check-package.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
