Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F733606A327
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HA2rP7aB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A4BE40B8A;
	Sun, 13 Dec 2026 21:38:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qcBwnrsUNs7V; Sun, 13 Dec 2026 21:38:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 73C7C40721
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197911;
	b=KOyytFwSivtJMY6ORO9y95KoJ1gp3gQkIGkcdEipRSzwRZHFCKIYBSh07F7YF9PUsVmG
	 h+XMr+igMNvtIEbhISN4dEwxJP9PgtyGXZqcSXJdjqxm9VW7zt9sHGHGt50haqYCEarIJ
	 haGu1Jj0iDKLig1IMpLTd1cf7ccojxRffXHlenfT5x70J0iMgrQyeLXeCt4MiXF8mhwAx
	 bUSUvn/jbyweZlN2VifazNuMun+vSKW3YZWLmtVQNgWlxXCSDIGFkJ59/FT7trZfVj0IX
	 SRx+6KQ6Iq/UAdkhTdyNgsvkFjVlzZCph5Jyst9fVzjRjy5saTm9xDbmtpH93AZLBNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197911;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=8ZYTpqGbQUqOPBWyHTWiyvRvKDa+O6df5HjwUh6XaHs=;
	b=sMs2MHdakuyCQSbw92iXngcpQg5ZuZL0+UZ75Sg7y35qVTmzJVs8L04nVd4QxlAxaVmo
	 QtyjTJ8bnZgXf8dQzVDEaZwyw4lUeX1zlUR6UmqBB6z+SpiONFOpCLq6wgMQUIAE/VnOU
	 JeEUdsmYi5XYqkBxmKiMMZG/RHe/HSadT8WqAEMy7n3UnYuA1xeJQ+q017zD9wfyxk+vh
	 H64MdNf+JS+5uDhw0K8o/y3yXyV4J924L9eCTbJnHinKYEIOR+0qHQF4+cNBnbbLQRYy7
	 ZbrlS9oT7O7ae7Nvc/jAJ1O77PnwxDByPq9rRHG8bCZjW0E/6b5HArKn7S3lAJp/t/Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197911;
	bh=8ZYTpqGbQUqOPBWyHTWiyvRvKDa+O6df5HjwUh6XaHs=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=HA2rP7aBT9/Z0qzNbzI82Qfk5lvXlg9AqMmYjA/OAQYX3RoGSm4w2KAa3gWjx+g9q
	 +sEzleMI89E0DNvR55Xt6uY/bODN9y9CT7YJNIwi/gC2745LaKpP5iBaOCED1SW1ha
	 pOXYZ/3edSkiX0dd1MKWId2tkJyB4SeuRIrutd1qLV2bbviHiIWDFlp7jM3GT2AEao
	 2PwoBc6Ktua7rahQt4ckcQIyt/RYartZ4F7V5jqhY0fKBq2qxcGoB5su2oWS0hBbVD
	 pyM7ePTmpqJG3VotGgkjgP/8pPo1acsw7rurkWj2O0k/Ho+jkcZ6myp2AfGZm4lSHp
	 V0QLzCSfXq80Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 73C7C40721;
	Sun, 13 Dec 2026 21:38:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 49902364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:38:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2FEC780E04
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:38:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RNYOd8GT9vLr for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:38:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8780F80D10
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8780F80D10
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:38:27 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id CB8AC5FFA3;
 Sun, 13 Dec 2026 22:38:24 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:38:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:38:24 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261211171130.3630445-5-james.hilliard1@gmail.com>
References: <20261211171130.3630445-5-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <a8868cb0c780fb3603556ef12ce581af@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-selenium: bump to version
 4.55.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/2026 18:11, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
