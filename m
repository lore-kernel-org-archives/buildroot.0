Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88307606A334
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YI9tARrD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mAU1b5u4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0E0AF40B07;
	Wed, 23 Dec 2026 08:54:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gQMaHBkVAyvQ; Wed, 23 Dec 2026 08:54:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F19B740AD3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016043;
	b=rwoW3M2o2Cv4xLw8c+KTuNzzZC+ZeNbP/hyDq9VTgmQ+OoslnRMVC1gP3swM/G2Co0HZ
	 tPHE0M1R6RjCHcQ/0zjKLnpCz6rmutqw9ZN0BSutTXZKl1qFa+QQzNkgvHfVGxDY8gU0k
	 0hMj0+ZS2ej3+jC1D7ApBih1xUpNYw+6iLw+YQgi/7RhXSOw4Sv4+VpyKncEA3eVFddf2
	 J+VJOc4JO4I+nxXewWdNOWgAvdkGoEKuC7KstkGADyDX7XqQWyPdmnn4or0SjfGJykEcK
	 95BAql4JAnxRqF2aZeWPwks59NRyTouDyxt+ln0FGRJuJN/v8YrY8HK90xZxteSis9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016043;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ROs4thXQSsZmjmKIaimmC2jsS15kPqL2PDPJ90AZg9U=;
	b=n/2vD+orvlIDVfpOXsjXUQGO+ZHKQnJUq+rNhWNG/aKm/OBvUMSVmWv4fFkg3C0p1PFE
	 N+wq6aoFAWSA380Swm7F9/sWWff4VGivfUJxrng4Xly12YC0tjaAxaN8CDxxRzF6Ymyb5
	 K0jBzE0+czIkvoyFbR9vygoeAKyqJlvdRDa0jCpQRbOMwztpFNoAy0rBipA9e0B51pN7b
	 kP397+OKqcxB14PfmkPgahUHg8aHo3GxmfUT7jAsjslblG0brMwRGtFxR8EMpEeT40AAq
	 zPg98XtiKT9AA/WBxFCbtFdZdoFJICNzLOFnqXKWjvz5MQ10QIAjBROFIgCC157DocA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mAU1b5u4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016043;
	bh=ROs4thXQSsZmjmKIaimmC2jsS15kPqL2PDPJ90AZg9U=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YI9tARrDE8hpaRj+hW9t93woJfHEKWlYhW/SF2nnMzbjE2D3A5nFRYRET+og+iWIM
	 Ao9oLBuP8ibLFRJXXIxn90+yG1xyb/93dJgHIsVXaYeGMZgtFG22AjgKBlnY9j10us
	 7p3wRIeq8uRSaWrH4+EIfpd0lqz9zLlggcIymKkNCQ89ZT1EzzS1qrrXwBDYovzdFI
	 EAQGmyJz+cORTbzKsbD6IRAo6hcYrahx/17a6OStwzsZNLQvyKZfcR2vqrFIUoLwVZ
	 hk/JolGQgBl6ct5sVdOxigM47MVbjAppFxnlda6dktznCi6HVq4W4ijdKwucGWbqOx
	 mi+8zOBSkC5qA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F19B740AD3;
	Wed, 23 Dec 2026 08:54:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B428345
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0B65940AE3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QN3Zd96n4hwd for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:53:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0B42B40AD3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=mAU1b5u4
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0B42B40AD3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:53:57 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI6dxQvcuV5J9gI6dxChYC; Wed, 23 Dec 2026 09:53:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016035; bh=15sfIMq7giy40yu0eEgLjQsWssO4InHbx84kqDgmRm8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=mAU1b5u49dx2v+bVgdU+XId44twQZj92YK/0mX+0iF+q6np/p3HmcRcz1BR53sxsz
 +ajbS9aS5UqQhg2d7Uw54hT7KH0HA/hWX/o48RovGb1lsoHp6KQlWHjm2vF73gDJ0D
 X5wOsZKO2KCUfSw29+YeZi4rGcOuOKDDcvkCg0caxw3hjqZ7iXxi2EeNnRXjtDmgqY
 UjzkGfKArdtIwAxLOYB4k2bezMYP75UUT2Tab+ZIakTJl3idJn+OBq+LFCBCHeeYdp
 Hlm4vRUY7pesyXCOEATN3twLRxlsWCdQNaEy+zbwpdo+Oz4z7VBtQ6rSGwvZjNefOs
 tKhi695TCtzqg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: frcomdev@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:53:55 +0100
Message-ID: <179801602103.3730859.2460725896684873672@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260428171759.2571-1-frcomdev@gmail.com>
References: <20260428171759.2571-1-frcomdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIIUNpeSQNgZjPQiDYbquHW5SufSmtr3yxt1PGuLnVAdM7zLwGBK1ujaPpT2/fToK5Sw+Xpj+uN9JTkP7GkrZ936O85CfrkQt1thqbn7RTB7pqp4hlPh
 kupWidxqpXbDYrkRuGysbLnG7b/WQwZvXWaiGH0gZVMd8JScjDTUagWo8XHpFzZ9YeyGXDVF8+mzH/bodfBFGRSrE0875jElXCbMjxSn935lAzfdHj8YoVcm
 wAuW8zolStVGT7T3PWkK3w==
Subject: Re: [Buildroot] [PATCH 02/13] package/python-requests-unixsocket2:
 new package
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

> +PYTHON_REQUESTS_UNIXSOCKET2_SETUP_TYPE = pep517

I checked the 1.0.1 sdist. Its pyproject.toml specifies hatchling.build.
The generic pep517 setup type only pulls in host-python-pypa-build and
host-python-installer. Please use hatch so the build also gets
host-python-hatchling in a clean output directory.

> +	select BR2_PACKAGE_PYTHON_REQUESTS # runtime

The upstream requirements are requests >= 2.32.3 and urllib3 >= 2.4.0,
both below 3. Master satisfies both and requests already selects
urllib3. I verified the source and LICENSE hashes.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
