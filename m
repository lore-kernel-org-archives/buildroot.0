Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8427606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Zwd8IoI+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B6CBC4059B;
	Mon, 28 Dec 2026 16:20:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vYUzHGnQcR9W; Mon, 28 Dec 2026 16:20:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C9669405B1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798474843;
	b=ppiHRt+YUvdKikXy9W1sJzJbL9O+2cgp9y+OVX47j7NyPvZec95djY6yXdjZVMVQABX2
	 oIRLP4LTXYzupWD7+eeEZJjGjovxmBN+AcNf2VuQGmhnh1C0yf18PRHPiKaoyqCKQp0vl
	 h9HnBJ03u8TOPS7Jom23xQU+AHtNiCFmF2LB7c57vFIpAnQmXHncRZEpMrhFcoLculOXg
	 6l/GcjoCO4IjkSTlC2roKQfxZMbZYOk8tiMeVCxsUOcRb6c+s3erTlcmQ5OFq+YaDQu0N
	 l4bojNE4m3fLtFgyPaH2wk2hLp41FtxpZyydWeUwYb+SkLzE3FzHTfjgKKGfPhm29lg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798474843;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Y/KnIoXkzZbkbvQb0E9PvysJK5MbaJvGEMvVao6f/Bs=;
	b=OAddiH0ThBFB7vpkCB2uqDrB2ULM+sRbPUgW61atD+q3mudUN6ECfWztcymqy/LMZaaV
	 6QHykUtpa0kqzTKcGC4BIU8CX4ylMf4ReIQ5WoJdCGMFXA/96ik3F0O7JL2m6WbEgOYJZ
	 TT7xZnWojZTbSDfdN7QJS180DniDjB96pczoWHbjIh7kr3jz2zmjCdN1AlbV6GYIKPm6Z
	 cW793wxLoPY0/qVhWlPDgA0UBdTfKZ56Yy/M2qAYpyINRyZlEmvYAeZgy+gGuoZpxmO0a
	 NS0pLWJXbat1eGwhJOARvkwSwNlhqg4SvGK+nSLkhFdjLoTAr8PUCU7Vj7Y+Lbn0JfA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798474843;
	bh=Y/KnIoXkzZbkbvQb0E9PvysJK5MbaJvGEMvVao6f/Bs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Zwd8IoI+LkRPSKqcEi/iBw76p1HWlA2FWRfKg7zWgzWxylZLXb8zstQtYrWdbfPmo
	 vQae8b0snveEpfuwhmYtesUuQkINmePdt940lprI7C2ZU6l0NlpUYC7INubJikAIX8
	 a87b8Ij3wd5SuF0mqjjtKomdmdSJO1WRNidokFP0dn9GvnNwTZtNxoLMc8a+bmJRBn
	 I5r41Fs5+YJMxhZmZKkyQH1ImuDicDt9x/s8/i71iXB8jEX/k39zsOxTSr+E71jxBO
	 HxxaZ++BzfMNRAozTTnlk/Pg5ZCaPqChS+NtMIBmGURIH0t4DO6PjuhaY05Mf2tvLG
	 pCpTzEtSf3AsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C9669405B1;
	Mon, 28 Dec 2026 16:20:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 31C1F2FE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:20:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 238D680A79
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:20:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5gLWGy3BGYxE for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:20:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 80EA880A78
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 80EA880A78
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:20:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 4CB441A1C7A
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:20:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0D86C60776;
 Mon, 28 Dec 2026 16:20:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 875E811550051; Mon, 28 Dec 2026 17:20:37 +0100 (CET)
Date: Mon, 28 Dec 2026 17:20:36 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Thomas Perale <thomas.perale@mind.be>
Message-ID: <azKMJeHWeXr12C09@windsurf>
References: <20261228170951.1736498-07-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228170951.1736498-07-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2026.08.x] package/util-linux: ignore
 CVE-2026-13595
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 05:10:39PM +0100, Giulio Benetti wrote:
> CVE-2026-13595, a use-after-free in libblkid nested partition probing,
> is fixed in 2.41.5 by commit 132d9c8aa ("libblkid: fix use-after-free
> in nested partition probing"), a backport of master commit c0186f14fbdb.
> The NVD entry only marks versions before 2.42.2 as affected, so
> pkg-stats still reports it for util-linux and util-linux-libs 2.41.5.

This should be reported to NVD instead. See
https://lore.kernel.org/buildroot/20250517183423.07951665@windsurf/
for example.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
