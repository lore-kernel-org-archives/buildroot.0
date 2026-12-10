Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CA3606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 17:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SDfZSLhs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NwwnFjoI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 910888085D;
	Thu, 10 Dec 2026 17:32:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ha7YZfXP6qVl; Thu, 10 Dec 2026 17:32:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D1EEC80DDA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796923954;
	b=TBC5csMBMtNbmbsCH+xjyYls0x8AaPmy4tYZcboNvNwXnXfM+fP7+uU3DZ4RJdCxdoXr
	 Ie5DS9ixxPsR3YuWlsXWbdFEtKN5Pns3e8oVFAP5V6vprl4g2HQ1IY6V5uihn0+JkGZed
	 xLDf61D4baBq7AdY50UfXv62VMo+/gPazFiwOE61Lmr6KPE3I1V7jP7NpdbrrOmnCf1rU
	 NRRm/5wryxmeoKzia32bYyOpjt58F2w4HBNzocoGf/vIZNXc2WcRxsIuIHLSGSxg9akWQ
	 hjjbgfH44HtiydGespyR3RZSt1I+H1EoGA42+qRn0MNApWggi4LZddq4CzCJ43uYQFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796923954;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ctYOfvcArgT3TJFbQxB4N2EFRhuaMFpyyPOFremq6X8=;
	b=QlrGZ/DyaYf8e05B0LyOGwb1lbP9m2cI/TtCTTPZhjyUu1oFa7LefCvkIyJglVjFxDsS
	 ieyokXOrmN6a5JHDkzJwYMIC1q9AuSD+DAr3L2vuVhmIR+uXs60kFz5l6cgjrAAg7Y7zT
	 Y20zafVdobEMNZLouKxah00lB+cMxmwdIfRjPbFbVpKOFuQf/+900LgnH5J6AMoUL6dun
	 GxvqdtyErHL5HeL9fqVqDAawMEB8xoejnuOIRGICMT8bbQq9sPNcnYkikBNBzz2i+Z+EH
	 Y00sslXfqejMY2roybZWDT9w7XuX87w/W1xSExl9kHwltLp8vYA9lUrCTCbryjKAxJg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NwwnFjoI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796923953;
	bh=ctYOfvcArgT3TJFbQxB4N2EFRhuaMFpyyPOFremq6X8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SDfZSLhs9QnkYk8vrDaGrZ9Q4dcNPQsYa0zxL6PGNK8tTa5Tvp4fMSNVxehQxYvo5
	 sBe9sA7AwzbnSByBtNeltzJDEVJiyeRBzOIOP8b0ShUskMnupywTvydrlPdWdQJ+nQ
	 UuhUs64vTgs8MRm8LuT9c672he6x2jWeK2HzouE5OJws59f1hFanJbKGp2Z2KwUlbI
	 YZ0z5E7Cs1N2ZT5ZO9QOwkZC5Y1sAqRIF8R4ul8v4T3fGVdS8kMxG2HO7K5hzc3CDQ
	 Ab4mSw2mp3guvIuoaRkBh13m3sSpurADzfuIU00koiuPRApVVLJO+MxPay+uLHVa90
	 bq7CNYfjlRY0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D1EEC80DDA;
	Thu, 10 Dec 2026 17:32:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D43C3478
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:32:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BA64D8085D
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:32:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z5v_Rb7jXdXP for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 17:32:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CB0ED80DDA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.132;
 helo=smtpdh18-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NwwnFjoI
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CB0ED80DDA
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:32:30 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bi0MxCAjMFYYXbi0Mx5LuI; Thu, 10 Dec 2026 18:32:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796923950; bh=prJvJD9YQZsqkDlGCG2C1XC68Rbwvxl3JLQspCd3weI=;
 h=From:To:Subject:Date:MIME-Version;
 b=NwwnFjoI/ih2+GIJZeBSo/kEwM4/TIKyvFDMkpMzhH4ZytQQxN5/nKcBRZR6qHBvQ
 cnlQlS7XoT2zkVI6HiQhmkPy1LQGP8yPd7Ipatdh/C2VypZ2yj7HhiOMspr4FFNmAN
 AG7mFF/IQaQSiLpbSVIeBRGUKdR0cjtXqWXEEwNm0lnohVtnvsNx6IfZC5xRW8SSdW
 phXcVsp56XpiDMnLsST/I/+07P8SP3o62F+MaWsl3bUiVkg8OZ7UBzV2Urkt+4vkJ6
 CZgiotoNvGaNKHnZeIejsF5cpVPqAkFGoAA5F1d94v1p93fU2O3bmv7mqRkfYO/RJR
 O8WO5U9BD8OhA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 18:32:29 +0100
Message-ID: <20261210173230.3985219-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20251025143622.79553-1-thomas@devoogdt.com>
References: <20251025143622.79553-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPd1wvxh6mNsnK9uYGreFnBsn/hjZmhrB7KjIS8pmAb1HvbOi4Kdjt5OgIzu/VvAJ4q7OfHh9nA3Rw0MHik2fpzpGWc4FFykNqf8AIPhuhrkobr2PXXw
 1Fae36Pmvg1Ps9GpLRc5ePeAuTwyxbE0GeERHVYyMzzyU4ed44AHYIvRGOAIHW4GtMRTJH99s+MdoIpNp/DXJlViswfOowxAzwjY1ODp4aCh0RCS5bnlNnIC
 bzP719lKEwHHuVb37Fa7Hw==
Subject: Re: [Buildroot] [PATCH v1] package/python-certifi: add host
 selection option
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

Hi Thomas,

On 25/10/25, Thomas Devoogdt wrote:
> Adding this for private usage.

The change itself is fine: host-python-certifi already exists (used by
python-requests and python-matplotlib), and there are precedents for
user-selectable host python modules (python-six, python-lxml,
python-greenlet, ...).

But please give a use case in the commit log, e.g. host scripts in
post-build/post-image that need a CA bundle. "Private usage" is
unlikely to convince the maintainers to add a menu entry.

> +	  Python package for providing Mozilla's CA Bundle.

OK. With a better commit log:

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
