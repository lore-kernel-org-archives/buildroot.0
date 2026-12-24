Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345B4606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pIYA3CK4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CBiPShAo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0877280DAC;
	Thu, 24 Dec 2026 14:04:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cg7Iu9NgJF-6; Thu, 24 Dec 2026 14:04:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 48EEB80CB1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121040;
	b=I05qNYz1AedjBvHaQwTEeWDLSkTFuZdaYAEXiLT8Qjq09hneJsa7RgiNUwIENvMmpCgt
	 L480PhHSkreOAro61T7/vvPJ+4Pbe07tqq6UAEkMshxsKtlelPLeb2JCN1WVPfhXHVe0f
	 X7XYiU0FkySMkov/h2ZFpWt4VAtlnAJFIq22I8a3rFpwLNQ6J2QyadKiQjFJnemy3btZK
	 uZ5hH19LmGloT3ql0nv3O0KBSVeRTY3K9Oerq/IR40Ekc59HVQoh22DiGSBjvHg4EuIPn
	 vGNE9hFUAU9ZyxRez0Jr4SndRpr9b9hSuLstxOnQ142nLQC/b2xVsXSkavkjbQ34ipA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121040;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=RZJdM4K/NAc2UYn/rUDYpH1cq4rAiiFAGZtcBWGfo+g=;
	b=jXq10AKjyvyFz/sQNDbTq65CW0xAV9DTIw4FAiB8+0gULVuEsZoMzynF4FLHdlS8gO+d
	 nCGdcBisirfZy+8bB3xg3he1KjXCOCi+RUHjjY3fhwog1LZVgzntCRUlzVAH+D3X4XlVA
	 2w6qbdu8Yr0soA5r+jTqqGT/60BKnhU14Wj/cv/XW7KUqezminHjhjyVA1od97q5hJqzF
	 v44KM2bhWwiQLT/ZiHTpW3K57XfSLL5CQZIXycVPhottdpVFPCLAkilnLgPFgkz5xhHz5
	 l33JHzKF8yZ/WcXO80Ng+QayoRHgxT3o2b1nIMB3d1zPd/WXEmGmRypPw4ZfJhIzhqg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CBiPShAo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121040;
	bh=RZJdM4K/NAc2UYn/rUDYpH1cq4rAiiFAGZtcBWGfo+g=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pIYA3CK4Zpj+21nchXwlWPRKPa8m3V4lA1p2z3gLvP6N/jAqCRM2s5jPgSyXAa/av
	 +F8PZzhbN53tMpV7N98cNlxNa/2XKYnm1xqLBRZzIY7R3sydueNcN4x0VAnZ7tvdWg
	 xOPcVXS8E349FmTbjsnPZKFo4mKYDj918ZC5s9waORA443o4HyqyUBFdQKFehfP37j
	 phQT3woqJ+jHyDp5RJzSiA6XAdW80YbFDtc1gl/uXLM5WGgn+tfT9HpkJI+pZcQA3d
	 HY42s+WNSY6gQhTCzsXv3NMItWj6paL60Ugy9oj3e3LTg1tDNN/p+wneCuaXQF/bD+
	 Y4LPYYDfsYRjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 48EEB80CB1;
	Thu, 24 Dec 2026 14:04:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 712D175
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:03:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 56D4480CB1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:03:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id peoOQTqNJFSd for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:03:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4FAA280AD1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=CBiPShAo
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4FAA280AD1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:03:53 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjQ6xQ44uFTWRgjQ7xAqyN; Thu, 24 Dec 2026 15:03:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121031; bh=a3+D29bBjycLeO4GP4HXcblK6gIpnQiVQ5ALdZ4bZxw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=CBiPShAoqXKRUoW0J1+Yvj41CSq8/Qf6NwxuDxhWmVMDiiKPavOYZrFyAtnz4oKWl
 U/vOeCSkh5X1Om2N8Sgo6hcTi87IYj25CFYmMuh0L42XuJ7Nc7eaY2Qvm/1iZWLx4o
 262Ymirl3aAKjgU4l4PtXrx/g9xz85x27Aefa5ZE86V9iFgpckyPxkrGP6tdBLsG4s
 4N0MkF9cOjnaxF3NtqYNOVwbpFbkTlresMMGRqDtgZF9WJrnJ529DE2xnHiQAQ0l31
 +NOCOC4pfdQ7izTVLrRFqRgpX4p0QFuQXzE6Z8c8zQnwDs6e5B9TVm9BC4JBS1Eud2
 5QMJfFaxgFnWQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20241021132634.2435063-3-kory.maincent@bootlin.com>
References: <20241021132634.2435063-1-kory.maincent@bootlin.com>
 <20241021132634.2435063-3-kory.maincent@bootlin.com>
Message-ID: <179812103162.3799525.12807972520551806974@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:03:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOEwrNjc/gC5uRhc4KqZOs0uooNrF3dUULt0iz0zbucTPnGR+CBWvPbhssI4kJQ/xWLKkZ2Iwocj1/qs/5pMyAIkr3i7uWFTJKNi4dxAao15bcIe9bDI
 kRKCO06R7en6drL3MU72Vffa+7kMm0ZYdlQZ4f4H79cl6dwHouS/ZavGEgRXhIiLRpZ+m9+lzd8oUj18hHzH/fN5oK18/n82Cyz/BCD9nAXlg0Be0C83Flej
 9jZcegGajymRkjxGP589aCFKucJI7SuDE+JM1knQ1MA=
Subject: Re: [Buildroot] [PATCH v7 2/3] package/python-click: Add support
 for host package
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kory,

> +$(eval $(host-python-package))

I built host-python-click and ran a small decorated command with
click.testing.CliRunner under Buildroot's host Python. The captured
output matched.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
