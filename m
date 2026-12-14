Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3A0606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 19:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cd+GQ1BE;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=tAMMBm/2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F3A0F608CD;
	Mon, 14 Dec 2026 19:00:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2w9-w2AJ6u6S; Mon, 14 Dec 2026 19:00:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D994160879
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797274845;
	b=P6rZjJ+ilBoaWOKky9aXOhuYcvcqwn5aR9qm1ouNlcidzgEvMyUdHTb4sky7WWZs3zHj
	 CN4bQvbFRYwz2b7yuYtqfDaMnvfF1tfZucNqqwhDxow7jc+DbSKzsgArmOZ5rZPTFE2Zd
	 WHZ7OShlNuH8yV1cWbmU1zVqhhAPekOQ5HK81udrQxOr4KanAVCdFSSNP8D9TfcrCCUAO
	 p+V4lhgTrcfvjeFqUC72BHI2qfinGLI3gerWtuY3dvzVKuyf1zwKjkgP/oOpfLUkPfgYq
	 wML6OiUj/MkVQQYP53vjBBfuvss4nGt81e+E0yCqtfRXG41AzQ5tiwxxi/6eK4+RxIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797274845;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dN1++hQrXcWshXmcvMJX9d+3zgQU0mvKtBhafG0bD7E=;
	b=j50H9jZy/Cv5jWO7zmD0Iu0T8Lpx7qRvIKet9djWec4QjXsEzsXJAXI8O62OFjmbOqgz
	 FhwYiKDiDUtA1Mf78SvSboPecwWi+LmgRzb1jLmnizG5gCS6ViMbD7MfiGvigRt6YBlTr
	 dgIUpyWZnv+eCbXGkFNuVCoh4mjLTZedflJbb66uUdB5mU5gzQQYGkzTd1crHLLZZ8JOw
	 HRu6IRhgMMF5jFVtz0z4DDFz3xp4t31/f4pfu+dI+wgOsglxgaOpVYNQeeB3eYJIACRPt
	 Ox+GTxdGkmVlD3I/FDlmoa/YsWvugEsQWKY7wA7v9b1bV7Y3+Bbiv1or8QuCrTaBPrw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797274844;
	bh=dN1++hQrXcWshXmcvMJX9d+3zgQU0mvKtBhafG0bD7E=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cd+GQ1BE/E+PFr+/8hl8GcnoV0fx7ddUnmDYDSah97YbUVAw+ZvL44A7NWx5Vd9Df
	 4amut+h4fKvur9udwhh2AaJcpb3G/N35mMEj20JzVWv/vyqi6yV8FwXl03liwbjiRy
	 jJqQOrWNXqdfiVOL0Qe+uHH0b4sIBljy9/fLm1BwqK/OEUZRbBhb9MZV+Dha0IXjAY
	 SXGGOO/4em766+93mbmapyxotOYG+M+LZvUlqI2lYAfeW5xeZIkz0TAsEemJhuVSvB
	 t3iinF2I7hpFwP6kNExlf+hwPQ+4HbVupNWHQJh8Veq631LEp+52qY9tkSnQnwZ+G9
	 KjHWcYqNG/RVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D994160879;
	Mon, 14 Dec 2026 19:00:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 429F24AB
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 19:00:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 30550405C8
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 19:00:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xzcg8V-hVBlM for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 19:00:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EBF53405B4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=tAMMBm/2
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EBF53405B4
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 19:00:40 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=tAMMBm/2SJ9WVU80XIxP+FXf7kwHry+nG6rVj5nJjDajWy75R+mY9GUJO3R7bTs8rQ3yzY+8/37FsTGcl5X4ZcnaxYmqpz2kOJAZUiRVs++VmIIHOakLMCTPtKWNpscp9PvwkoR9sxp1fiHfnrMG/dCDQJq4X3aQ061cW+8vOPayNSVEZX7ahxB8ruYJN/CzUtIv1DdDdvaMj+pr5dF+HSnY/qZG2UncVRryqezvRY+Dr6ppOwKGTkPtEyfKm4V2JR/Hciw0SlND0kKBaALgn3gkFObK3QdF92gzLImzMRImKrk7aWxrTLmcT8/JD36UbjRwaR8c+jj859rpzp0p7A==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=3NLW8G/j8+1Pj7o1URhDOXvji+F+a6KV3m23pODYl48=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1814044042; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 19:00:37 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xdBHn-00000003olh-47tX;
 Mon, 14 Dec 2026 20:00:35 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: buildroot@buildroot.org,  linux-amarula@amarulasolutions.com
In-Reply-To: <20261214180858.812011-1-dario.binacchi@amarulasolutions.com>
 (Dario Binacchi's message of "Mon, 14 Dec 2026 19:08:58 +0100")
References: <20261214180858.812011-1-dario.binacchi@amarulasolutions.com>
Date: Mon, 14 Dec 2026 20:00:35 +0100
Message-ID: <87ecbj6624.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/atf: bump to version 0.27.1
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Dario" == Dario Binacchi <dario.binacchi@amarulasolutions.com> writes:

 > Drop the patch, since the release tarball now ships the missing
 > file [1].

 > Release notes:
 > https://github.com/freebsd/atf/releases/tag/atf-0.27.1

 > [1] https://github.com/freebsd/atf/commit/bffebd59578e5faafcd111c31ccebdfaef622924

 > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
