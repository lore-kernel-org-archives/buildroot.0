Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEEF606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WuC3azeB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cl0MKGNa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 61EF560B1A;
	Wed, 23 Dec 2026 11:10:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SoSuHa82zDXg; Wed, 23 Dec 2026 11:10:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 89EE160AFF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024204;
	b=Zf9H6PM30vZ3rmVxWujMNHK4P0z2DFCZsFzTgSs0jFAhf/j+XFutkwD/rGGl+Qzw6s1l
	 vkNR0HmlbhVz1tPDxtH3PCABiBa/QCfrBIwWoOIuO8YalaWZ/MCSlesdJFd6ojptvLMXZ
	 bE/T4c/IHNmdFnTJ1ppffCVmCiQTqy0KusNPIugrAKWMAc/MwF24WUqcW9JOk7EMJMjrR
	 hICPu1rv0MlXtzkdAc/Fvsj3aeVVjxiPQRyXRQ332IrY9yYQvr7Bobqt87flcoe2v3TAd
	 x7MthfH8Qzmx7CaV4sIlbjlRGPooooqwJZ7H/rZWRfMjld0KjvGU1/tFPUpXSPThhRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024204;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=cUFYXI421/V3vf3GuJ+aq3UtBzCHQ58sDDRogM4OnJQ=;
	b=kavVRZPSgyPUtgzsAbSbtt5EOGtcN7PpY3U0jLaxwbQiyBXgjy6YhV/1MXCjvqUdE6h4
	 A40FJH1uDX/ycEVtMKLxs2S7DMbSU1tGp6auyoFhyBUwEHHOs7vpomejEBWP0NzcZ9RbU
	 xeLdFkc1rX9J15iACtzMlEvFu0zDNKNbeYI3UoWfLP5Prne6ZLjvryFL7Sn1wK7JEg0p9
	 Wv2RGDTWMGTx0pOnpYqYw+vZ5D9+RXzSM9zZfqnQOMyGvvnZTMxFAAYHbewgxTy2cnoNc
	 b0JCDcCD4ag+l7YIJ8zUIXx/3JPS7cfAyHAaMQPhBql3q1PW2QjJCqXuSJoAI7nJVNA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024204;
	bh=cUFYXI421/V3vf3GuJ+aq3UtBzCHQ58sDDRogM4OnJQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WuC3azeBao7g66L16lwwg5rIQ3pemzDK28/ynr6lnZ5VuQXJhCdPaJr0UUHpr5trl
	 fUwEE+/I7y6JL1hFF/7kjR/bn0zg8vvzZDAPeFB4kqoMtPqzU967C8j08CgNqoPb2k
	 jd6dGwsfpwzXmqQRWKQLpeVk+hhFmgtNrRGVZcd6iDHSp8lhFyqy4FzIcYp4Y0YKAX
	 6mFjfg11GVOKWPWEzoHQAEGIvX+hO0FiazzT4gwdR25QoeihRZYEJQazNVYPnVi4JK
	 amEHKCUifN0j+FYc4Sn99ZUz818xKaweVLHZZh0prUlZsKNaCQN7O/TKWkhfEYrxUF
	 71kEackberwzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89EE160AFF;
	Wed, 23 Dec 2026 11:10:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 237B375
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 092FD401B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Upw29yVEdMX3 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:10:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0DB3540120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.132;
 helo=smtpcmd12132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=cl0MKGNa
Received: from smtpcmd12132.aruba.it (smtpcmd12132.aruba.it [62.149.156.132])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0DB3540120
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:59 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKEJxTUmCV5J9gKEJxEZQf; Wed, 23 Dec 2026 12:09:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024199; bh=xV7+dcsdIvVIlVj48hKkvbGI4GwpzTitIUWM919ieMk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=cl0MKGNaXJkgsB64DyK7WsTlOqRwrPs06JFWkX38U6PPK+c5+ALoPDuQ0gZsYSZVR
 RlYDLVdDqeZAWEijuKCVaAAwId5+jAnFY01q0a6DxJNaOsfB/PL5mKUjTeaNbaz8uC
 YDZCk147r9+xQVNzac/UR2i6HUz5xacIlWxGiHhX7MxdbsM6+GYWM3ekYpmlD2oswB
 Km5Q717He+IFYFNpxFZJvM9/DPQ5yBOke8ptr2fdmPrxmo+yK9WWBoks8UQuLSI6Kf
 2nKk2Aod+5WT1WqxVpnZEN2LbHtzrUjbvb1e/CtF6MbXACxi8D8TDiBOzF8Cn3j0uC
 X24mE4hJBYfFA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>
Date: Wed, 23 Dec 2026 12:09:59 +0100
Message-ID: <20261223110959.1753968-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260624140645.185318-3-thomas.perale@mind.be>
References: <20260624140645.185318-1-thomas.perale@mind.be>
 <20260624140645.185318-3-thomas.perale@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNmwPmmlj5s71AcpblGkssI4UUtEO6v6vFbnjhOZwJH486auVLQFWUSTiSTrwXLFH8CExKrW/aaX7qBrAIerj8QjMzJqw/N0mYJ/2t46tC1tH8OhGCrY
 dxn4x8R86X2Lk7IU9GoQYt5lqCW255617EoFzibB6HsFv4+ZX70poizP0RH33/XUs6ELDud3gxLgYIs+CMJYnyudfq/pvwZ/8DMWu3QNRAY5fI26iS7+hfyN
 C+ClE2xd6Wk9rskujAVUWfm7t3jIb/xvp6SqwADos87VfezgOfV44vSRGNIkmewgamcpfgb/urtIiah+PXVMyw==
Subject: Re: [Buildroot] [RFC PATCH 02/14] utils/checkpackagelib/lib_mk.py:
 check _STATUS value is supported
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> +    CVE_STATUS = re.compile(r"^[A-Z0-9_]+(CVE-\d{4}-\d+)_STATUS\s*=\s*(\S+)")

I exercised check_line() with a few assignments. It flags an unknown
status, but both an empty right-hand side and "fixed extra" pass
silently. The first fails to match and the second only captures the
first word.

Could you match the assignment first, then validate the entire stripped
value after removing any trailing make comment? Please add tests for
both cases and for a valid value followed by a comment.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
