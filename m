Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DB1606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GPCiU2hf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=k3XJvoAi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9FA6D60B05;
	Wed, 23 Dec 2026 11:10:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h7ylDDbu2wFM; Wed, 23 Dec 2026 11:10:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B599760B1B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024231;
	b=GVwvz0UQY6bj7ls2aMhUFDL4TYERaOpcgCxhjMyOk9zUaYJL2ezaO6H80A39m02xyD4h
	 w/NnmaZdcSMZYj+YXJp0bOgZHHjN8+a1TBeUEfMeeL74VoMw/mg9Bzg5h2UOcEn+UdWaN
	 h1t5y6/9IhR3z+pP8SaWJuYafy6WkuOfyyjNZrtjLf+HA3A3Er1biaP2JQZvWHSUyQzcC
	 jNZB6tksRTPfjZ6Sr5mlyxp0VAMnauMBjAatXfl+YOiMnXwMqeF1A8FHEfyrQLIszIZq8
	 ERtTGC0pgbbkfnLYqdczZbIXvvtLOdqFZ4MysySg6PVt2Co54IvFwqjbx3yIYdbT6iA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024231;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Hz69qF6DFnVDOg7MvLlpUnful6OCVxkwWJDIWqNiU+U=;
	b=p9Cfj1ay4009O8m5lRarWRJ67K6C+Oo/rcx+Wifjc/e3YH99CAC4HPU51YfANJ/d6rH8
	 N6oZHlyrivhamyEPKTn0D7zc+hNlJEkBJEEGcal1+OcxDS67Zrz2kunSB2yMrll4iVGdk
	 4YWRTptdIAiMa6H8a/P7QhL6e2xGpEYzJbAuAagNMd3X6V+7uI4jlGD7UO+uQasVQfOrW
	 3eoU4XaUtM4oRii6MwYtR+2tcRFrZMHjP8oayYJimfAC/2yR8FLzTv6jGEA21QXHCJz3g
	 1kIciRLhJWTQHetc4Tkuy+N9tgAXU4Own71xgm0T4gaID+xk7NbnCNgBG0WH7cG4Uww==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024231;
	bh=Hz69qF6DFnVDOg7MvLlpUnful6OCVxkwWJDIWqNiU+U=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GPCiU2hfq2py7RO/kbz2ya2kwkoVx6XT6ha1ljRl37vmwgMt3wDXpgJ3kytySmT+f
	 S1XoR4qfYL/G90vm3fOKbK/xoSr14h8rl5rX/6m2CfJ4Z3mSSEjWyP9P3/DvvO6M6i
	 cb3/sILXJGF6Gq3+GLkIUSj2ovhl9e4O5EVeYa8y7NAUJ8INPphPT3Mc7YKySsc9AF
	 7qAuTFqTyTrQBDHa46FA/2U+8bOBOU/6dNmPJ1a9Id5Q17GCU51tXMRaj1FbwQO7XU
	 VqyZAZ24AwZq+aLFE0lzJVkdwRQ748cVdVHSfkjVRX81JGBWquovn5yzj+sFK2kc+A
	 5xYJRLkWzBODQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B599760B1B;
	Wed, 23 Dec 2026 11:10:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 36A852A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1B8E280EBC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z6YtSyX_7lxH for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:10:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0391880AF1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=k3XJvoAi
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0391880AF1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:25 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKEhx6GB96VShgKEhxiMFM; Wed, 23 Dec 2026 12:10:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024223; bh=wXEDMt5cGcxrJs2cdLX4YB8BDOH0egdNAjSrGYyfJjw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=k3XJvoAif5oG3Go+glg9QkuBlFy+bne/Re1g9nLpaTl2wp26FJPRpyTvkDKDFZQ1v
 +8KBZyafHDdDAHSm52Y63sVRZAds59pRj8K7oFJLyzEoZhSNXXR0mu7vCp6hP97u8Z
 1EQCDHBcPc3gUPcMM5grHVuenlev3/oRRqoAVyBgbXT8PdhBtJASZ+uNLkmvRF36GN
 3iSi6jSgoGWJ9inh2bT4yhM53Q2aooWWk/6DXlQQINVnWNtUUVMwssDpL8zA2cmpBy
 zy7ezzWvSRJgwm/Q0fnaWJi7mav28E/51W0IuxnTMbTT479XHcH0UobfMyZPzaOykL
 6yqL4iw1rrjYw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>
Date: Wed, 23 Dec 2026 12:10:22 +0100
Message-ID: <20261223111022.1765165-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260624140645.185318-11-thomas.perale@mind.be>
References: <20260624140645.185318-1-thomas.perale@mind.be>
 <20260624140645.185318-11-thomas.perale@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAyaCnCzptjXVet3M0GwbtZ0BYsl8GKQ0cWaOrqiKVknjwaKLW2lH6e0i2NJkq9oJGRb2CWox08aMJnvH+++D6OrZah70xSi7RVG0Dec5NeIr/Ff/TUI
 8ZgbPXXcWWwM1HUVSZ2rujSmB4OtzIlst2dUctHfU10mfh294DeD3sccghGkbsyHdyCrUwmtEmrnV+ZbvCQfy068I76R9aULWrLkwy3UfM1IV8wlmfN5RKBe
 rDf1OCpzMKR/fpGgWwmQQLUrNyvyCtiB2QURmqFMJ5Tm9ZhUhgg2+KAzrCjIThEZcEWqnIJTdIIl01fMC7YWug==
Subject: Re: [Buildroot] [RFC PATCH 10/14] package/libuci: add vulnerability
 details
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

> +LIBUCI_CVE-2019-15513_STATUS = fixed
> +LIBUCI_CVE-2019-15513_DETAIL = 19e29ffc15dbd958e8e6a648ee0982c68353516f

I checked libuci-show-info with the series applied. The existing ignore
entry is preserved and the exported detail matches the full commit ID
from the old comment.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
