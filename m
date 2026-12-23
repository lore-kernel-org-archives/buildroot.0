Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7DC606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SlZwfKug;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=HQTujykA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CACDA608D2;
	Wed, 23 Dec 2026 08:56:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TaYA2CXcf5g8; Wed, 23 Dec 2026 08:56:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E67B060AAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016180;
	b=kox6zUXk49KjMPAhgGA+siXkB7cyrTetqKlWw+0E0bEPzMHCqLZv/DSnGKsey7WLVajF
	 RHcqfGMqCKCK4akN/EWCRPyaIgROjqgqPF5PXxB5+XEZlQI1vtDpuKK0VuBuakIQLyBpZ
	 p2Zd02NJKg/abddJqx9S7/XmD85P0QXcmjrYoxmkdlef06kJr9FJio9MsCAb7nvZPOTac
	 4Jj6zrWTi1W2cnXcVBA9FzZt9rUiA3IfiGJiG2awQ999XenLzPm0kzQpihcB1OoSrONcL
	 fJCyPXAtx4RNuxuJP4CpKI/IOdkjAVgmZ3jJa+AA/fR48rjcT33rm2eqonNfeQH14ng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016180;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=63YIebF6iWVRL6Oe73nPV671DuYs/wfHJPV3idX1Q1Y=;
	b=ZxqCrOwtT5F/8GpmVzVoor4rPac8kGZoFyACcH0ltZs8GSkRU3dmQ8UAGxbWp7yXQoWb
	 2EukoZ1XNXw4mF1203qJc5ZRV8+BbgPGVd4DUclzdbDjxyguxe4n71lGGuYo1Xs62TqKX
	 rwMjjp8yydyRG/qkc6Kta/28l7KoyXQbv35+AuqZ17/pLEdcJ5tXaK33VIn9/DIQAmys0
	 KskZ6NQw032+8mZTb91h3wkyle9gZW34PPE7yEQVHv4lOKs6CQ33MYQBdHdw6kMtODCJz
	 LI5sAbgnWH93C5B+fLVfrlqBY6pTMPXwNvJ/NNlJU5YQwHJf2ypQcljI+TfOuON99OQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016180;
	bh=63YIebF6iWVRL6Oe73nPV671DuYs/wfHJPV3idX1Q1Y=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SlZwfKugt8o5dWqwufJlGdOo6FVoFhh2B/t8TPS53yZXjp0y0SXg9zGR3NnKMvSwY
	 kvVi+5GfDmK+nNbx88P9fe1xCcmiE9h3ozgQM176mgJ0K+pW3qdXVscgT9bK5WK3Pj
	 TrUWKWHsIBGfUoiWTxUyJdj6MqtKwDADiE2sW+wwFmMjTmJxemOXLiWVa3eSBvRuud
	 1/togxInNBhOut+mVWJen9xYEmopR2fWP0WjMKqzy5AnJZtCmgPEVBVa4W0KDNZYLR
	 cbODuc8t5iYD4YVNSkpOfDVYvzq+2giIK7nC/8M/bZJpYc/z4XWfrwSYJy34uZc3qm
	 +G4P3lUpQeYvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E67B060AAA;
	Wed, 23 Dec 2026 08:56:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E6C342F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CC62E402E0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J7XCjCJhe_lL for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:56:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0227B402BE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=HQTujykA
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0227B402BE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:16 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI8ux4XJI6VShgI8uxh8dj; Wed, 23 Dec 2026 09:56:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016176; bh=MRgy1gcnzrHh1wi86mUp4AM6chbTcNzId/FPLoXP5m4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=HQTujykA+wQudgj3hWzhEnhLd2jL98j8KfflDYi+VIrQe4UzVLaHy/FHfdx9WpA6U
 pruscfF1XiSGXzvKmp+iL6cdLmW0RSvhJfkoJJwzRnDZVWOE/Mb1Lfcl/osCQdtvG+
 onccnyhwWhMbvB1oS/NQZSl/S1oV2QCb2GeonZR1XtSOnHlhgupbHNQKA8/eTgJsRM
 /0hRawoLDLyXALkRw2Kxy0+bs5fImh41tue1VtLzMzjSIwmKmYCoi1BAcr+f9lRZtW
 aYNkh0ClXByU0t25aGaHH46XGjC4PaJnTCUg0lQCL3J5YoL+FjCZ/Zhay8N+tTliOR
 IAPlErLYdz7Cg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: jeanmichel.hautbois@yoseli.org
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:56:16 +0100
Message-ID: <179801602286.3730859.11153109296947301594@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260607130219.1350128-4-jeanmichel.hautbois@yoseli.org>
References: <20260424132326.825570-1-jeanmichel.hautbois@yoseli.org>
 <20260607130219.1350128-4-jeanmichel.hautbois@yoseli.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBZKw9lsGwvsLJHCWLfAsQczlUtlAqQUjFaCb5sRmynaAEOkqOtk3HEYOttfvP9Wzg/JaNc+Skh6CnttPGCeN749x6TLolD7CGOt32yh+MbsZ9q3LZfm
 eGMnqR6YmwnwkWZIj0xc6e0Z2NQMAl+EtOgK9YhTE11bK7891/lFWtjlyylS4DkKVXTsBn9swHaJ2tEFo5nveyVdl5fJCdTq1vYIvJgaFpyXRegxB25tCz7h
 53fJ4Bw7bTwFAH5ckBEL5VNHtAU3bVeyVAY1o01mxEw=
Subject: Re: [Buildroot] [PATCH v2 3/8] package/gcc: force --with-arch=cf on
 m68k MCF5441x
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jean-Michel,

> +ifeq ($(BR2_m68k_cf5441x),y)
> +HOST_GCC_COMMON_CONF_OPTS += --with-arch=cf
> +endif

I checked GCC 15.3 config.gcc and the default CPU check in m68k/t-mlibs.
With the new CPU selected, printvars showed both --with-arch=cf and
--with-cpu=54418 in HOST_GCC_COMMON_CONF_OPTS. For 5208 and 68040 I saw
only their respective --with-cpu options. I checked configuration only.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
