Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2B0606A334
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FowNerXM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OJtLzB6y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A354C40B3E;
	Wed, 23 Dec 2026 08:54:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yaheZMSjGGeX; Wed, 23 Dec 2026 08:54:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C07FD40B0C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016068;
	b=flrVLlZWAewA1CIqNrwml9JLTNPze+4oJyWZQZOAg+C53J3Nu6kIwbrcxb988bQrX4R/
	 Kl5XsEzJmqtYzpIkAv7C9nwI0+5J9j7UuziJHj9QP+sDBhy2fu08FTT0DWTWuxTqsCQEY
	 Oxy0+bDLn3P4jwIYiWvWDFLWNwA7UpciVySobc8Vy3VhNbJXLmKRtxMMSTWuuCK1uc03M
	 LhBJqkDLLLYtGphzF3S3WAbMphUrqNnpzOQ201+96fUcUv1+Zel1LXacQUhgon2b1Z3pE
	 FdZnCQ2HFvdTZhX+meEfmjJhRgYyBBqdhVQrzBCi1pICefx2nPyHp+md4lHDoumkWYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016068;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=tqr/nrXqn9fOPe/slNUbIAX3HvxLnPNE1m7mm9AfqXs=;
	b=bs3sOBgAoUMDW4hakq6SqFeupiyzY6wPz0wZhM/c8z7XGjW726RzBrz2OELHU9H1dq3m
	 i5OcC3sYzsex66I9CGPxKUAmowzyE+RBOB476mRXNko4o5gPtevb8d3JffSgLL/wSeaSt
	 KpTcv/WQmh+zKr6dDna9nxShd7OPf1Gi4BNdYOzQYP4rH9F768jrRdjLDSUFowRnyfUNY
	 ikMe6Gf9gG5wL88pjdGP+Lh+IwXgpoHLVm2sSympnT4Y6yH8ka4FYhwsdSanWlRPTJmU+
	 RyQfiqL54kTvf7lh83jbakXOXDFX64NI0iODvE0SVJLe2fBJshyrMuz/zkO8lf3h7jA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016068;
	bh=tqr/nrXqn9fOPe/slNUbIAX3HvxLnPNE1m7mm9AfqXs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FowNerXMAEeR/m1YfpfaT/gvjdYqGAQfo5gk2qWlVmJiQwzmVdg7cJkrGRQi0BdNK
	 zcf+a3DIj43OyA585tMcNa94HaaDeyxtDernrOdwnV93VWGCZeJlqGxK43vOiwEDyl
	 60ASa0zvSzSTo5uly9046ov/8od0yE/fYwDew7szelXet4vL9kGJUShIekON0h9aHI
	 Hf2lUB86rMZuScr3BtXBsXpKJ0H9RSPVr1cV1aOLz9zA15DgBRfQmyPJDzBKGEJbxY
	 ELdFpJPCgCxVMnqnd24uGpsSZk0wXilwvxpypz5pIEQ/Ch8LfPZa7ON3B8LSTvlQBB
	 lWjMHt9IOqJEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C07FD40B0C;
	Wed, 23 Dec 2026 08:54:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0013B345
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E63E6402BE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YmZk3yViWth5 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:54:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DBA19402C3
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OJtLzB6y
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DBA19402C3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:21 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI71x4W1M6VShgI71xh7jP; Wed, 23 Dec 2026 09:54:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016059; bh=Uw1wuxjQkeIXmLMcSeOQRmsvdjyew2RHKeJBjew052s=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OJtLzB6ymLjgMrulpi7Hl+cef6JEXl1l7jUag5iOn2K8w5nHLYeE2tLp0OYk0CxQn
 wGtL+Bc4WXyDcbr/IUyBUlwLHjDEqpWtGJ/iicfUbWK0R3wFyJdetJK9TDu3Nu40my
 oF2bq0s1NQ8AUu/J+EmZurR6bgqlzCkqJBtYNRJToFYHju28wUYIl7w6+w9wcuta6Z
 0l0GqRZD9kSXs2rpVaBZAXu4XzCWgmnLBsZPolrisD1s3Mnl0S8w5sdHUDBRkzJ5vo
 cEtjKuByiawBMn9apzx6ftJyuABJejWFxjLTLav3Tg2XuooIgrCgBKw39mA/+LLMeV
 fI1egda5VlYXQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: frcomdev@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:54:19 +0100
Message-ID: <179801602131.3730859.1948083954212233973@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260428172732.2815-1-frcomdev@gmail.com>
References: <20260428172732.2815-1-frcomdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfB7hDcPVlzU4cN87XvIdc+i5NMqQ4IbZ3jkRASrI5YskxW2S/kD//XLhO4d0LRXNPy+9WuyKgoOVgbrJcyFisXoaEhIUyUpmORqzcYrfu9qCVz9Cwc6x
 TygOYXoEfRiKfd8HKMQjMaQTU5d8V3Wx+ChXmPVvMfiGY3pjoMjmzBnuMn0AdpNC2v1KBYqV1rTVcAbAIu07sVtqW6s7SCx3QSteXyAT0eWep+uvUzIvjKYE
 LtKP639O1qnSxH3J4LN9YQ==
Subject: Re: [Buildroot] [PATCH 11/13] package/python-azure-core: new
 package (1.39.0)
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

> +    select BR2_PACKAGE_PYTHON_PIP
> +    select BR2_PACKAGE_PYTHON_REQUESTS
> +    select BR2_PACKAGE_PYTHON_SIX
> +    select BR2_PACKAGE_PYTHON_TYPING_EXTENSIONS

I checked azure-core 1.39.0. Its mandatory requirements are requests and
typing-extensions. Why are pip and six needed? I confirmed that both end
up enabled in my target configuration. Please drop them unless there is
a specific runtime use.

> +PYTHON_AZURE_CORE_DEPENDENCIES = python-requests python-six python-typing-extensions

Please keep runtime dependencies in Config.in and reserve this list for
packages needed during the build. check-package also flagged the space
indentation in Config.in.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
